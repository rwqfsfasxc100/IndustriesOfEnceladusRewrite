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

extends Reference

const _000 = {
	"system":"SYSTEM_SALVAGE_ARM_LIGHT",
	"price":87500,
	"manual":"SYSTEM_SALVAGE_ARM_MANUAL",
	"test_protocol":"arm",
	"warn_if_electric_below":100,
	"equipment_type":"EQUIPMENT_MANIPULATOR_LIGHT",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_CENTER",
}

const _001 = {
	"system":"SYSTEM_SALVAGE_ARM_LIGHT-L",
	"price":87500,
	"name_override":"SYSTEM_SALVAGE_ARM_LIGHT",
	"manual":"SYSTEM_SALVAGE_ARM_MANUAL",
	"test_protocol":"arm",
	"warn_if_electric_below":100,
	"equipment_type":"EQUIPMENT_MANIPULATOR_LIGHT",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_LEFT",
}

const _002 = {
	"system":"SYSTEM_SALVAGE_ARM_LIGHT-R",
	"price":87500,
	"name_override":"SYSTEM_SALVAGE_ARM_LIGHT",
	"manual":"SYSTEM_SALVAGE_ARM_MANUAL",
	"test_protocol":"arm",
	"warn_if_electric_below":100,
	"equipment_type":"EQUIPMENT_MANIPULATOR_LIGHT",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_RIGHT",
}

const _003 = {
	"system":"SYSTEM_SALVAGE_ARM_HEAVY",
	"price":125000,
	"manual":"SYSTEM_SALVAGE_ARM_MANUAL",
	"test_protocol":"arm",
	"warn_if_electric_below":100,
	"equipment_type":"EQUIPMENT_MANIPULATION_ARMS",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_CENTER",
}

const _004 = {
	"system":"SYSTEM_SALVAGE_ARM_HEAVY-L",
	"price":125000,
	"name_override":"SYSTEM_SALVAGE_ARM_HEAVY",
	"manual":"SYSTEM_SALVAGE_ARM_MANUAL",
	"test_protocol":"arm",
	"warn_if_electric_below":100,
	"equipment_type":"EQUIPMENT_MANIPULATION_ARMS",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_LEFT",
}

const _005 = {
	"system":"SYSTEM_SALVAGE_ARM_HEAVY-R",
	"price":125000,
	"name_override":"SYSTEM_SALVAGE_ARM_HEAVY",
	"manual":"SYSTEM_SALVAGE_ARM_MANUAL",
	"test_protocol":"arm",
	"warn_if_electric_below":100,
	"equipment_type":"EQUIPMENT_MANIPULATION_ARMS",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_RIGHT",
}

const _006 = {
	"system":"SYSTEM_MWTIGHTBEAM",
	"price":165000,
	"manual":"SYSTEM_MWG_MANUAL",
	"equipment_type":"EQUIPMENT_MICROWAVES",
	"slot_type":"HARDPOINT",
}

const _007 = {
	"system":"SYSTEM_MWTIGHTBEAM_PDT",
	"price":265000,
	"manual":"SYSTEM_PDMWG_MANUAL",
	"test_protocol":"pdt",
	"equipment_type":"EQUIPMENT_TURRETS",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_CENTER",
}

const _008 = {
	"system":"SYSTEM_MWTIGHTBEAM_PDT-L",
	"price":265000,
	"name_override":"SYSTEM_MWTIGHTBEAM_PDT",
	"manual":"SYSTEM_PDMWG_MANUAL",
	"test_protocol":"pdt",
	"equipment_type":"EQUIPMENT_TURRETS",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_LEFT",
}

const _009 = {
	"system":"SYSTEM_MWTIGHTBEAM_PDT-R",
	"price":265000,
	"name_override":"SYSTEM_MWTIGHTBEAM_PDT",
	"manual":"SYSTEM_PDMWG_MANUAL",
	"test_protocol":"pdt",
	"equipment_type":"EQUIPMENT_TURRETS",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_RIGHT",
}

const _010 = {
	"system":"SYSTEM_PDTL",
	"price":300000,
	"manual":"SYSTEM_PDTL_MANUAL",
	"test_protocol":"pdt",
	"story_flag":"hardware.nakamura",
	"story_flag_min":5,
	"warn_if_electric_below":100,
	"equipment_type":"EQUIPMENT_TURRETS",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_CENTER",
}

const _011 = {
	"system":"SYSTEM_PDTL-L",
	"price":300000,
	"name_override":"SYSTEM_PDTL",
	"manual":"SYSTEM_PDTL_MANUAL",
	"test_protocol":"pdt",
	"story_flag":"hardware.nakamura",
	"story_flag_min":5,
	"warn_if_electric_below":100,
	"equipment_type":"EQUIPMENT_TURRETS",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_LEFT",
}

const _012 = {
	"system":"SYSTEM_PDTL-R",
	"price":300000,
	"name_override":"SYSTEM_PDTL",
	"manual":"SYSTEM_PDTL_MANUAL",
	"test_protocol":"pdt",
	"story_flag":"hardware.nakamura",
	"story_flag_min":5,
	"warn_if_electric_below":100,
	"equipment_type":"EQUIPMENT_TURRETS",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_RIGHT",
}

const _013 = {
	"system":"SYSTEM_DND_HARVTUG",
	"price":385000,
	"manual":"SYSTEM_DND_TS_MANUAL",
	"test_protocol":"drone",
	"warn_if_electric_below":50,
	"equipment_type":"EQUIPMENT_NANODRONES",
	"slot_type":"HARDPOINT",
}

const _014 = {
	"system":"SYSTEM_DND_HARVHAUL",
	"price":525000,
	"manual":"SYSTEM_DND_HAUL_MANUAL",
	"test_protocol":"drone",
	"warn_if_electric_below":50,
	"equipment_type":"EQUIPMENT_NANODRONES",
	"slot_type":"HARDPOINT",
}

const _015 = {
	"system":"SYSTEM_EXODYN-L",
	"price":132500,
	"name_override":"SYSTEM_EXODYN",
	"manual":"SYSTEM_EXSTORAGE_MANUAL",
	"test_protocol":"detach",
	"equipment_type":"EQUIPMENT_CARGO_CONTAINER",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_LEFT",
}

const _016 = {
	"system":"SYSTEM_EXODYN-R",
	"price":132500,
	"name_override":"SYSTEM_EXODYN",
	"manual":"SYSTEM_EXSTORAGE_MANUAL",
	"test_protocol":"detach",
	"equipment_type":"EQUIPMENT_CARGO_CONTAINER",
	"slot_type":"HARDPOINT",
	"alignment":"ALIGNMENT_RIGHT",
}

const _017 = {
	"system":"SYSTEM_AMMO_200",
	"price":500,
	"manual":"SYSTEM_AMMO_MANUAL",
	"num_val":200,
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_MASS_DRIVER_AMMUNITION",
	"slot_type":"MASS_DRIVER_AMMUNITION",
	"REGISTER_AMMO":{
		"delivery_speed":100
	},
}

const _018 = {
	"system":"SYSTEM_AMMO_100000",
	"price":750000,
	"manual":"SYSTEM_AMMO_MANUAL",
	"num_val":100000,
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_MASS_DRIVER_AMMUNITION",
	"slot_type":"MASS_DRIVER_AMMUNITION",
}

const _019 = {
	"system":"SYSTEM_DND_100000",
	"price":2000000,
	"manual":"SYSTEM_DND_MANUAL",
	"num_val":100000,
	"test_protocol":"drone",
	"equipment_type":"CONSUMABLE_NANODRONES",
	"slot_type":"NANODRONE_STORAGE",
}

const _020 = {
	"system":"SYSTEM_FUEL_1000000",
	"price":750000,
	"manual":"SYSTEM_FUEL_MANUAL",
	"num_val":1000000,
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_PROPELLANT",
	"slot_type":"PROPELLANT_TANK",
}

const _021 = {
	"system":"SYSTEM_FUEL_2000000",
	"price":1950000,
	"manual":"SYSTEM_FUEL_MANUAL",
	"num_val":2000000,
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_PROPELLANT",
	"slot_type":"PROPELLANT_TANK",
}

const _022 = {
	"system":"SYSTEM_THRUSTER_PNTRM",
	"price":22750,
	"manual":"SYSTEM_THRUSTER_MANUAL",
	"test_protocol":"autopilot",
	"warn_if_thermal_below":0.9,
	"warn_if_electric_below":40,
	"equipment_type":"THRUSTER_STANDARD_REACTION_CONTROL_THRUSTERS",
	"slot_type":"STANDARD_REACTION_CONTROL_THRUSTERS",
}

const _023 = {
	"system":"SYSTEM_THRUSTER_BLAST",
	"price":15500,
	"manual":"SYSTEM_THRUSTER_MANUAL",
	"test_protocol":"autopilot",
	"warn_if_thermal_below":3,
	"warn_if_electric_below":72,
	"equipment_type":"THRUSTER_STANDARD_REACTION_CONTROL_THRUSTERS",
	"slot_type":"STANDARD_REACTION_CONTROL_THRUSTERS",
}

const _024 = {
	"system":"SYSTEM_THRUSTER_PIN150",
	"price":31500,
	"manual":"SYSTEM_THRUSTER_MANUAL",
	"test_protocol":"autopilot",
	"warn_if_electric_below":90,
	"equipment_type":"THRUSTER_STANDARD_REACTION_CONTROL_THRUSTERS",
	"slot_type":"STANDARD_REACTION_CONTROL_THRUSTERS",
}

const _025 = {
	"system":"SYSTEM_MAIN_ENGINE_SOYUZ",
	"price":35000,
	"manual":"SYSTEM_MAIN_ENGINE_MANUAL",
	"test_protocol":"autopilot",
	"warn_if_electric_below":60,
	"equipment_type":"THRUSTER_STANDARD_MAIN_ENGINE",
	"slot_type":"STANDARD_MAIN_ENGINE",
}

const _026 = {
	"system":"SYSTEM_MAIN_ENGINE_THUNDER",
	"price":102000,
	"manual":"SYSTEM_MAIN_ENGINE_MANUAL",
	"test_protocol":"autopilot",
	"story_flag":"ringrace",
	"story_flag_min":1,
	"warn_if_electric_below":100,
	"equipment_type":"THRUSTER_STANDARD_MAIN_ENGINE",
	"slot_type":"STANDARD_MAIN_ENGINE",
}

const _027 = {
	"system":"SYSTEM_MAIN_ENGINE_GEMINI",
	"price":345000,
	"manual":"SYSTEM_MAIN_ENGINE_MANUAL",
	"test_protocol":"autopilot",
	"warn_if_thermal_below":5.6,
	"warn_if_electric_below":250,
	"equipment_type":"THRUSTER_STANDARD_MAIN_ENGINE",
	"slot_type":"STANDARD_MAIN_ENGINE",
}

const _028 = {
	"system":"SYSTEM_MAIN_ENGINE_PMS",
	"price":4000,
	"manual":"SYSTEM_MAIN_ENGINE_MANUAL",
	"test_protocol":"autopilot",
	"warn_if_thermal_below":4.5,
	"warn_if_electric_below":20,
	"equipment_type":"THRUSTER_STANDARD_MAIN_ENGINE",
	"slot_type":"STANDARD_MAIN_ENGINE",
}

const _029 = {
	"system":"SYSTEM_MAIN_ENGINE_NANI",
	"price":425000,
	"manual":"SYSTEM_MAIN_ENGINE_MANUAL",
	"test_protocol":"autopilot",
	"warn_if_electric_below":200,
	"equipment_type":"THRUSTER_STANDARD_MAIN_ENGINE",
	"slot_type":"STANDARD_MAIN_ENGINE",
}

const _030 = {
	"system":"SYSTEM_MAIN_ENGINE_PIN1200",
	"price":1090000,
	"manual":"SYSTEM_MAIN_ENGINE_MANUAL",
	"test_protocol":"autopilot",
	"warn_if_electric_below":550,
	"equipment_type":"THRUSTER_STANDARD_MAIN_ENGINE",
	"slot_type":"STANDARD_MAIN_ENGINE",
}

const _031 = {
	"system":"SYSTEM_MAIN_ENGINE_CRACK",
	"price":1575000,
	"manual":"SYSTEM_MAIN_ENGINE_MANUAL",
	"test_protocol":"autopilot",
	"warn_if_electric_below":445,
	"equipment_type":"THRUSTER_STANDARD_MAIN_ENGINE",
	"slot_type":"STANDARD_MAIN_ENGINE",
}

const _032 = {
	"system":"SYSTEM_RODS_1",
	"price":20000,
	"manual":"SYSTEM_RODS_MANUAL",
	"num_val":1,
	"test_protocol":"takeoff",
	"equipment_type":"POWER_FISSION_RODS",
	"slot_type":"FISSION_RODS",
}

const _033 = {
	"system":"SYSTEM_CAPACITOR_100",
	"price":4000,
	"manual":"SYSTEM_CAPACITOR_MANUAL",
	"num_val":100,
	"test_protocol":"bootup",
	"equipment_type":"POWER_ULTRACAPACITOR",
	"slot_type":"ULTRACAPACITOR",
}

const _034 = {
	"system":"SYSTEM_CAPACITOR_700",
	"price":135000,
	"manual":"SYSTEM_CAPACITOR_MANUAL",
	"num_val":700,
	"test_protocol":"bootup",
	"equipment_type":"POWER_ULTRACAPACITOR",
	"slot_type":"ULTRACAPACITOR",
}

const _035 = {
	"system":"SYSTEM_CAPACITOR_1400",
	"price":292000,
	"manual":"SYSTEM_CAPACITOR_MANUAL",
	"num_val":1400,
	"test_protocol":"bootup",
	"equipment_type":"POWER_ULTRACAPACITOR",
	"slot_type":"ULTRACAPACITOR",
}

const _036 = {
	"system":"SYSTEM_TURBINE_20",
	"price":5000,
	"manual":"SYSTEM_TURBINE_MANUAL",
	"num_val":20,
	"test_protocol":"bootup",
	"equipment_type":"POWER_FISSION_TURBINE",
	"slot_type":"FISSION_TURBINE",
}

const _037 = {
	"system":"SYSTEM_TURBINE_160",
	"price":95000,
	"manual":"SYSTEM_TURBINE_MANUAL",
	"num_val":160,
	"test_protocol":"bootup",
	"equipment_type":"POWER_FISSION_TURBINE",
	"slot_type":"FISSION_TURBINE",
}

const _038 = {
	"system":"SYSTEM_TURBINE_320",
	"price":200000,
	"manual":"SYSTEM_TURBINE_MANUAL",
	"num_val":320,
	"test_protocol":"bootup",
	"equipment_type":"POWER_FISSION_TURBINE",
	"slot_type":"FISSION_TURBINE",
}

const _039 = {
	"system":"SYSTEM_AUX_MPD_1400",
	"price":1150000,
	"manual":"SYSTEM_AUX_MPD_MANUAL",
	"test_protocol":"bootup",
	"equipment_type":"POWER_AUX_POWER_SLOT",
	"slot_type":"AUX_POWER_SLOT",
	"auxiliary_power_unit":{
		"slots":[
			"aux.power"
		],
		"type":"MPDG",
		"repair_time":1,
		"fix_price":5000,
		"fix_time":4,
		"command":"",
		"power_draw":50000,
		"thermal":250000,
		"power_supply":1400000,
		"windup_time":3,
		"mass":12250
	},
}

const _040 = {
	"system":"SYSTEM_IOE_AUX_HYBRID",
	"price":915000,
	"manual":"SYSTEM_IOE_AUX_HYBRID_MANUAL",
	"test_protocol":"bootup",
	"equipment_type":"POWER_AUX_POWER_SLOT",
	"slot_type":"AUX_POWER_SLOT",
	"auxiliary_power_unit":{
		"slots":[
			"aux.power"
		],
		"type":"AUX_HYBRID",
		"system":"SYSTEM_IOE_AUX_HYBRID",
		"price":915000,
		"smes_power_draw":100000,
		"smes_power_supply":2000000,
		"smes_capacity":13500000,
		"mpdg_power_draw":35000,
		"mpdg_thermal":750000,
		"mpdg_power_supply":475000,
		"mass":7500
	},
}

const _041 = {
	"system":"SYSTEM_AUX_MPD_2000",
	"price":1425000,
	"manual":"SYSTEM_AUX_MPD_MANUAL",
	"test_protocol":"bootup",
	"equipment_type":"POWER_AUX_POWER_SLOT",
	"slot_type":"AUX_POWER_SLOT",
}

const _042 = {
	"system":"SYSTEM_AUX_SMES_10K",
	"price":140000,
	"manual":"SYSTEM_AUX_SMES_MANUAL",
	"test_protocol":"bootup",
	"equipment_type":"POWER_AUX_POWER_SLOT",
	"slot_type":"AUX_POWER_SLOT",
}

const _043 = {
	"system":"SYSTEM_CARGO_MPU_FURN",
	"price":650000,
	"manual":"SYSTEM_CARGO_MPU_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_BAY",
	"slot_type":"CARGO_BAY",
}

const _044 = {
	"system":"SYSTEM_CARGO_MPU_BULK",
	"price":1150000,
	"manual":"SYSTEM_CARGO_MPU_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_BAY",
	"slot_type":"CARGO_BAY",
}

const _045 = {
	"system":"SYSTEM_CARGO_MOD_BOLTS",
	"price":2500,
	"test_protocol":"takeoff",
	"equipment_type":"EQUIPMENT_HOLD_MODIFIER",
	"slot_type":"HOLD_MODIFIERS",
	"restriction":"HOLDMODIFIER_AMORPHIC",
}

const _046 = {
	"system":"SYSTEM_CARGO_MOD_2K",
	"price":40000,
	"manual":"SYSTEM_CARGO_MOD_BOTH_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"EQUIPMENT_HOLD_MODIFIER",
	"slot_type":"HOLD_MODIFIERS",
}

const _047 = {
	"system":"SYSTEM_CARGO_MOD_AMORPH4",
	"price":55000,
	"manual":"SYSTEM_CARGO_MOD_AMORPH_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"EQUIPMENT_HOLD_MODIFIER",
	"slot_type":"HOLD_MODIFIERS",
	"restriction":"HOLDMODIFIER_DIVIDED",
}

const _048 = {
	"system":"SYSTEM_CARGO_MOD_4K",
	"price":175000,
	"manual":"SYSTEM_CARGO_MOD_BOTH_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"EQUIPMENT_HOLD_MODIFIER",
	"slot_type":"HOLD_MODIFIERS",
}

const _049 = {
	"system":"SYSTEM_CARGO_MOD_AMORPH5",
	"price":275000,
	"manual":"SYSTEM_CARGO_MOD_AMORPH_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"EQUIPMENT_HOLD_MODIFIER",
	"slot_type":"HOLD_MODIFIERS",
	"restriction":"HOLDMODIFIER_DIVIDED",
}

const _050 = {
	"system":"SYSTEM_CARGO_MOD_6K",
	"price":450000,
	"manual":"SYSTEM_CARGO_MOD_BOTH_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"EQUIPMENT_HOLD_MODIFIER",
	"slot_type":"HOLD_MODIFIERS",
}

const _051 = {
	"system":"SYSTEM_CARGO_MOD_AMORPH6",
	"price":885000,
	"manual":"SYSTEM_CARGO_MOD_AMORPH_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"EQUIPMENT_HOLD_MODIFIER",
	"slot_type":"HOLD_MODIFIERS",
	"restriction":"HOLDMODIFIER_DIVIDED",
}

const _052 = {
	"system":"SYSTEM_CARGO_BAFFLES",
	"price":10000,
	"manual":"SYSTEM_CARGO_BAFFLES_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"EQUIPMENT_HOLD_MODIFIER",
	"slot_type":"HOLD_MODIFIERS",
}

const _053 = {
	"system":"SYSTEM_CARGO_BAFFLES",
	"price":15000,
	"manual":"SYSTEM_CARGO_BAFFLES_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_ACCESSORIES",
	"slot_type":"CARGO_ACCESSORIES",
}

const _054 = {
	"system":"SYSTEM_CARGO_PREPROC_P15",
	"price":85000,
	"manual":"SYSTEM_CARGO_AUX_PREPROC_SPEED_ADD_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_ACCESSORIES",
	"slot_type":"CARGO_ACCESSORIES",
}

const _055 = {
	"system":"SYSTEM_CARGO_PREPROC_M35",
	"price":865000,
	"manual":"SYSTEM_CARGO_AUX_PREPROC_SPEED_ADD_AND_MULTI_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_ACCESSORIES",
	"slot_type":"CARGO_ACCESSORIES",
}

const _056 = {
	"system":"SYSTEM_CARGO_PREPROC_M85",
	"price":2550000,
	"manual":"SYSTEM_CARGO_AUX_PREPROC_SPEED_MULTI_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_ACCESSORIES",
	"slot_type":"CARGO_ACCESSORIES",
}

const _057 = {
	"system":"SYSTEM_CARGO_AUX_PREPROC_0x30",
	"price":52000,
	"manual":"SYSTEM_CARGO_AUX_PREPROC_NOMINERAL_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_ACCESSORIES",
	"slot_type":"CARGO_ACCESSORIES",
}

const _058 = {
	"system":"SYSTEM_CARGO_AUX_STORAGE_4K",
	"price":150000,
	"manual":"SYSTEM_CARGO_AUX_STORAGE_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_ACCESSORIES",
	"slot_type":"CARGO_ACCESSORIES",
}

const _059 = {
	"system":"SYSTEM_CARGO_AUX_PREPROC_20x10",
	"price":225000,
	"manual":"SYSTEM_CARGO_AUX_PREPROC_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_ACCESSORIES",
	"slot_type":"CARGO_ACCESSORIES",
}

const _060 = {
	"system":"SYSTEM_CARGO_AUX_STORPROC_8K",
	"price":350000,
	"manual":"SYSTEM_CARGO_AUX_STORPROC_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_ACCESSORIES",
	"slot_type":"CARGO_ACCESSORIES",
}

const _061 = {
	"system":"SYSTEM_CARGO_AUX_PREPROC_40x20",
	"price":800000,
	"manual":"SYSTEM_CARGO_AUX_PREPROC_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_ACCESSORIES",
	"slot_type":"CARGO_ACCESSORIES",
}

const _062 = {
	"system":"SYSTEM_CARGO_AUX_FAB",
	"price":2250000,
	"manual":"SYSTEM_CARGO_AUX_FAB_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_ACCESSORIES",
	"slot_type":"CARGO_ACCESSORIES",
}

const _063 = {
	"system":"SYSTEM_CARGO_AUX_BIGFAB",
	"price":3650000,
	"manual":"SYSTEM_CARGO_AUX_BIGFAB_MANUAL",
	"capability_lock":true,
	"test_protocol":"cargo",
	"equipment_type":"CARGO_ACCESSORIES",
	"slot_type":"CARGO_ACCESSORIES",
}

const _064 = {
	"system":"SYSTEM_CREW_ADD_BUNK",
	"price":4000,
	"manual":"SYSTEM_CREW_ADD_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CREW_MODIFIER",
	"slot_type":"CREW_MODIFIERS",
}

const _065 = {
	"system":"SYSTEM_CREW_ADD_BUNK2",
	"price":7500,
	"manual":"SYSTEM_CREW_ADD_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CREW_MODIFIER",
	"slot_type":"CREW_MODIFIERS",
}

const _066 = {
	"system":"SYSTEM_CREW_MOD_HOME",
	"price":35000,
	"manual":"SYSTEM_CREW_ADD_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CREW_MODIFIER",
	"slot_type":"CREW_MODIFIERS",
}

const _067 = {
	"system":"SYSTEM_CREW_ADD_CAPSULE",
	"price":67500,
	"manual":"SYSTEM_CREW_ADD_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CREW_MODIFIER",
	"slot_type":"CREW_MODIFIERS",
}

const _068 = {
	"system":"SYSTEM_CREW_MOD_KMX",
	"manual":"SYSTEM_CREW_ADD_MANUAL",
	"price":120000,
	"test_protocol":"takeoff",
	"slot_type":"CREW_MODIFIERS",
	"equipment_type":"CREW_MODIFIER",
}

const _069 = {
	"system":"SYSTEM_CREW_MOD_OCM",
	"manual":"SYSTEM_CREW_ADD_MANUAL",
	"price":485000,
	"test_protocol":"takeoff",
	"slot_type":"CREW_MODIFIERS",
	"equipment_type":"CREW_MODIFIER",
}

const _070 = {
	"system":"SYSTEM_MAIN_ENGINE_ZURBIN",
	"price":3000000,
	"manual":"SYSTEM_MAIN_ENGINE_MANUAL",
	"test_protocol":"autopilot",
	"warn_if_electric_below":50,
	"equipment_type":"THRUSTER_LARGE_MAIN_ENGINE",
	"slot_type":"LARGE_TORCH",
}

const _071 = {
	"system":"SYSTEM_HULLVAT_AMMO_1",
	"price":105000,
	"manual":"SYSTEM_HULLVAT_AMMO_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _072 = {
	"system":"SYSTEM_HULLVAT_AMMO_2",
	"price":400000,
	"manual":"SYSTEM_HULLVAT_AMMO_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _073 = {
	"system":"SYSTEM_HULLVAT_AMMO_EXTEND_1",
	"price":675000,
	"manual":"SYSTEM_HULLVAT_AMMO_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _074 = {
	"system":"SYSTEM_HULLVAT_AMMO_EXTEND_2",
	"price":900000,
	"manual":"SYSTEM_HULLVAT_AMMO_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _075 = {
	"system":"SYSTEM_HULLVAT_AMMO_EXTEND_3",
	"price":1400000,
	"manual":"SYSTEM_HULLVAT_AMMO_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _076 = {
	"system":"SYSTEM_HULLVAT_NANO_1",
	"price":250000,
	"manual":"SYSTEM_HULLVAT_NANO_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _077 = {
	"system":"SYSTEM_HULLVAT_NANO_2",
	"price":750000,
	"manual":"SYSTEM_HULLVAT_NANO_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _078 = {
	"system":"SYSTEM_HULLVAT_NANO_EXTEND_1",
	"price":1000000,
	"manual":"SYSTEM_HULLVAT_NANO_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _079 = {
	"system":"SYSTEM_HULLVAT_NANO_EXTEND_2",
	"price":1500000,
	"manual":"SYSTEM_HULLVAT_NANO_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _080 = {
	"system":"SYSTEM_HULLVAT_NANO_EXTEND_3",
	"price":2250000,
	"manual":"SYSTEM_HULLVAT_NANO_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _081 = {
	"system":"SYSTEM_HULLVAT_PROP_1",
	"price":35000,
	"manual":"SYSTEM_HULLVAT_PROP_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _082 = {
	"system":"SYSTEM_HULLVAT_PROP_2",
	"price":100000,
	"manual":"SYSTEM_HULLVAT_PROP_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _083 = {
	"system":"SYSTEM_HULLVAT_PROP_EXTEND_1",
	"price":270000,
	"manual":"SYSTEM_HULLVAT_PROP_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _084 = {
	"system":"SYSTEM_HULLVAT_PROP_EXTEND_2",
	"price":435000,
	"manual":"SYSTEM_HULLVAT_PROP_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _085 = {
	"system":"SYSTEM_HULLVAT_PROP_EXTEND_3",
	"price":525000,
	"manual":"SYSTEM_HULLVAT_PROP_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _086 = {
	"system":"SYSTEM_HULLVAT_CONSUMABLESPEED_1",
	"price":260000,
	"manual":"SYSTEM_HULLVAT_CONSUMABLESPEED_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _087 = {
	"system":"SYSTEM_HULLVAT_CONSUMABLESPEED_2",
	"price":600000,
	"manual":"SYSTEM_HULLVAT_CONSUMABLESPEED_MANUAL",
	"test_protocol":"takeoff",
	"equipment_type":"CONSUMABLE_VAT",
	"slot_type":"HULL_VAT",
}

const _088 = {
	"system":"SYSTEM_SALVAGE_ARM_LONG",
	"price":215000,
	"manual":"SYSTEM_SALVAGE_ARM_MANUAL",
	"test_protocol":"arm",
	"warn_if_electric_below":100,
	"equipment_type":"EQUIPMENT_EIME_M",
	"slot_type":"PROPULSION_EIME_M",
}

const _089 = {
	"system":"SYSTEM_SALVAGE_ARM_LONG-L",
	"price":215000,
	"name_override":"SYSTEM_SALVAGE_ARM_LONG",
	"manual":"SYSTEM_SALVAGE_ARM_MANUAL",
	"test_protocol":"arm",
	"warn_if_electric_below":100,
	"equipment_type":"EQUIPMENT_EIME_M",
	"slot_type":"PROPULSION_EIME_M",
}

const _090 = {
	"system":"SYSTEM_SALVAGE_ARM_LONG-R",
	"price":215000,
	"name_override":"SYSTEM_SALVAGE_ARM_LONG",
	"manual":"SYSTEM_SALVAGE_ARM_MANUAL",
	"test_protocol":"arm",
	"warn_if_electric_below":100,
	"equipment_type":"EQUIPMENT_EIME_M",
	"slot_type":"PROPULSION_EIME_M",
}

const _091 = {
	"system":"IOE_SYSTEM_HULL_SHIELD_EMP",
	"price":800000,
	"manual":"IOE_SYSTEM_HULL_SHIELD_MANUAL",
	"test_protocol":"bootup",
	"story_flag":"ioe.achievement_unlocks.emp_shield",
	"story_flag_min":1,
	"equipment_type":"IOE_HULL_SHIELD",
	"slot_type":"IOE_HULL_SHIELDING",
}

const _092 = {
	"system":"IOE_SYSTEM_HULL_SHIELD_KINETIC",
	"price":650000,
	"manual":"IOE_SYSTEM_HULL_SHIELD_MANUAL",
	"test_protocol":"bootup",
	"story_flag":"ioe.achievement_unlocks.kinetic_shield",
	"story_flag_min":1,
	"equipment_type":"IOE_HULL_SHIELD",
	"slot_type":"IOE_HULL_SHIELDING",
}

const _093 = {
	"system":"IOE_SYSTEM_HULL_SHIELD_THERMAL",
	"price":515000,
	"manual":"IOE_SYSTEM_HULL_SHIELD_MANUAL",
	"story_flag":"ioe.achievement_unlocks.thermal_shield",
	"story_flag_min":1,
	"equipment_type":"IOE_HULL_SHIELD",
	"slot_type":"IOE_HULL_SHIELDING",
}

