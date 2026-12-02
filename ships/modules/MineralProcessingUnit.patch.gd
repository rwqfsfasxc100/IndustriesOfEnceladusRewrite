extends "res://ships/modules/MineralProcessingUnit.gd"

var bkgps : float = 0.0
var bmineralefficiency : float = 0.0
var bpower : float = 0.0

func _enter_tree():
	bkgps = float(kgps)
	bmineralefficiency = float(mineralEfficiency)
	bpower = float(powerDrawPerKg)

func setKgps(k):
	kgps = k

func setEfficiency(m):
	mineralEfficiency = m

func setPower(p):
	powerDrawPerKg = p

func getKgps(default : bool = true) -> float:
	return ship.getTunedValue(slotName, "TUNE_MPU_SPEED", bkgps) * (kgps / bkgps if default else 1.0)

func getTuneables():
	return {
		"TUNE_MPU_SPEED": {
			"type": "float", 
			"min": bkgps * 0.5, 
			"max": bkgps * 1.5, 
			"step": ceil(bkgps / 100.0), 
			"default": int(bkgps), 
			"current": getKgps(false), 
			"unit": "kg/s", 
			"testProtocol": "cargo"
		}
	}
