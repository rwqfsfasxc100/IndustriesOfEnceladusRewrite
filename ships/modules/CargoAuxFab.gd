# [license]
# SPDX-License-Identifier: LicenseRef-Proprietary
# Copyright © 2026 __hev (Benjamin Buckhurst). All Rights Reserved.
# 
# Redistribution and use in source and binary forms, with or without modification,
# are permitted provided that all following conditions are met:
# 
# 1. Redistributions of source code must retain the above copyright notice, this list of conditions and the following disclaimer.
# 
# 2. Redistributions in binary form must reproduce the above copyright notice, this list of conditions and the following disclaimer
# in the documentation and/or other materials provided with the distribution.
# 
# 3. Neither the name of the copyright holder nor the names of its contributors may be used to endorse or promote products
# derived from this software without specific prior written permission.
# 
# 4. The source code and the binary form, and any modifications made to them may not be used for the purpose of input data, reference code snippets and/or files, OR used in the training of, or improvement of machine learning algorithms,
# including but not limited to artificial intelligence, natural language processing, or data mining. This condition applies to any derivatives,
# modifications, or updates based on the Software code. Any usage of the source code or the binary form may not be present in any form as data fed, inputted, or provided to an AI, or present in any AI-training dataset is considered a breach of this License.
# 
# 5. Any projects deriving work from this project MUST include a copy of this license and all other license and/or copyright agreements posed within other source material,
# all of which must be followed to its entirety. Failure to follow these licenses prohibit all modification and redistribution of the material until all licensing has been reinstated.
# 
# THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” AND ANY EXPRESS OR IMPLIED WARRANTIES,
# INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED.
# IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY,
# OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS;
# OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
# OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE,
# EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
# [/license]

extends "res://IndustriesOfEnceladusRewrite/ships/modules/CargoAuxBase.gd"

export (float) var dronePrintTime = 0.0
export (float) var bulletPrintTime = 0.0
export (float) var powerDrawPrint = 70000.0
export (bool) var enabled = true
export (int) var modify_kgps_add = 0
export  (int, 10, 1000, 1) var modify_kgps_percent_multi = 100

const droneUnit = 0.1
const droneCostPerKg = {
	"Fe":0.8, 
	"Pt":0.2
}

const massDriverUnit = 10.0
const massDriverCostPerKg = {
	"Fe":0.9, 
	"V":0.1
}

var massDriverCostCache : Dictionary = Dictionary()
var droneCostCache : Dictionary = Dictionary()

onready var printA : AudioStreamPlayer = $PrintAudio

onready var dronePrintCtr : float = dronePrintTime
onready var bulletPrintCtr : float = bulletPrintTime

var power : float = 0

func getStatus():
	return 100

func getPower():
	return clamp(power, 0, 1)

func tryToDraw(cost : Dictionary, unit : float) -> bool:
	var ck : Array = cost.keys()
	for m in ck:
		var how : float = cost[m] * unit
		if ship.getProcessedCargo(m) < how:
			return false
		
	for m in ck:
		ship.removeProcessedCargo(m, cost[m] * unit)
	return true

var fabricationRate : float = 100.0
export (float) var tuneable_speed_min = 0.75
export (float) var tuneable_speed_max = 2.5

export (float) var material_low = 0.5
export (float) var material_high = 3.0
export (float) var max_efficiency_reduction = 100.0

func get_fabrication_rate() -> float:
	return ship.getTunedValue(slotName, "IOE_TUNE_FAB_SPEED", fabricationRate)

func powerFromRatio(x : float) -> float:
	return (( 1.0 / ( x * ( 3.0 - x )) - 1 ) * 1.8 + 2 )

func get_power():
	return powerDrawPrint * (get_fabrication_rate() / fabricationRate)

func material_efficiency() -> float:
	return range_lerp(get_fabrication_rate() / fabricationRate,material_low,material_high,0,1) * max_efficiency_reduction

func getTuneables():
	return {"IOE_TUNE_FAB_SPEED": {
		"type": "float", 
		"min": ceil(fabricationRate * tuneable_speed_min), 
		"max": ceil(fabricationRate * tuneable_speed_max), 
		"step": 5, 
		"default": fabricationRate, 
		"current": get_fabrication_rate(), 
		"unit": "%", 
		"testProtocol": "cargo"
	}}

func getParameters():
	var powerDrawKw : float = get_power()
	var speedRatio : float = float(fabricationRate / get_fabrication_rate())
	return {
		"IOE_TUNE_PARAMETER_PRINT_AMMO_SPEED" : ["%.1f" % ((1 / (bulletPrintTime * speedRatio)) * massDriverUnit), "kg/s"],
		"IOE_TUNE_PARAMETER_PRINT_DND_SPEED" : ["%.1f" % ((1 / (dronePrintTime * speedRatio)) * droneUnit), "kg/s"],
		"IOE_TUNE_PARAMETER_PRINT_POWER_DRAW" : ["%s" % [CurrentGame.formatThousands(powerDrawKw / 1000)], "MW"] if powerDrawKw > 1000 else ["%s" % [CurrentGame.formatThousands(powerDrawKw)], "kW"],
		"IOE_TUNE_PARAMETER_PRINT_MATERIAL_EFFICIENCY" : ["%.1f" % material_efficiency(), "%"]
	}


func calculate_costs():
	var modify : float = material_efficiency() / 100.0
	for m in droneCostPerKg:
		droneCostCache[m] = float(droneCostPerKg[m]) * (1 + modify)
	for m in massDriverCostPerKg:
		massDriverCostCache[m] = float(massDriverCostPerKg[m]) * (1 + modify)

func getAmmoCost():
	if massDriverCostCache:
		return massDriverCostCache
	return massDriverCostPerKg

func getDroneCost():
	if droneCostCache:
		return droneCostCache
	return droneCostPerKg


func _ready():
	if not removing:
		if not is_ready_to_build:
			yield(self,"do_build_system")
		var current_mpu : String = ship.getConfig("cargo.equipment","")
		calculate_costs()
		for node in ship.get_children():
			if "systemName" in node and node.systemName == current_mpu and "mineralEfficiency" in node and "kgps" in node and "powerDrawPerKg" in node:
				modifyProcessor(node,node.kgps,node.powerDrawPerKg)
				break

func _physics_process(delta : float):
	if enabled:
		if Tool.claim(ship):
			var pwr : float = get_power()
			var speedRatio : float = float(fabricationRate / get_fabrication_rate())
			var newBulletPrintTime : float = (bulletPrintTime * speedRatio)
			var newDronePrintTime : float = (dronePrintTime * speedRatio)
			
			var scaledBulletUnit : float = massDriverUnit
			var scaledDroneUnit : float = droneUnit
			
			if newBulletPrintTime < delta:
				scaledBulletUnit *= (delta/newBulletPrintTime)
			if newDronePrintTime < delta:
				scaledDroneUnit *= (delta/newDronePrintTime)
			
			
			if ship.droneParts + scaledDroneUnit <= ship.dronePartsMax and pwr > 0:
				if dronePrintCtr < newDronePrintTime:
					var p : float = pwr * delta
					if ship.drawEnergy(p) >= p * 0.9:
						dronePrintCtr += delta
						
			if ship.massDriverAmmo + scaledBulletUnit <= ship.massDriverAmmoMax and pwr > 0:
				if bulletPrintCtr < newBulletPrintTime:
					var p : float = pwr * delta
					if ship.drawEnergy(p) >= p * 0.9:
						bulletPrintCtr += delta
					
			if newBulletPrintTime > 0 and bulletPrintCtr >= newBulletPrintTime:
				if tryToDraw(getAmmoCost(), scaledBulletUnit):
					ship.addAmmo(scaledBulletUnit)
					bulletPrintCtr -= newBulletPrintTime
					if newBulletPrintTime > 1:
						if ship.isPlayerControlled() and printA:
							printA.play()
							
			if newDronePrintTime > 0 and dronePrintCtr >= newDronePrintTime:
				if tryToDraw(getDroneCost(), scaledDroneUnit):
					ship.addDrones(scaledDroneUnit)
					dronePrintCtr -= newDronePrintTime
					if newDronePrintTime > 1:
						if ship.isPlayerControlled() and printA:
							printA.play()
							
			Tool.release(ship)


func modifyProcessor(processor : Node2D,nodeKGPS : int,nodePower : float):
	var newKGPS : int = nodeKGPS * int((clamp(modify_kgps_percent_multi, 10, 1000) / 100.0))
	if newKGPS != 100.0 or modify_kgps_add != 0.0:
		processor.set("powerDrawPerKg",int(nodePower * (newKGPS / float(nodeKGPS))))
		processor.set("kgps",newKGPS)
