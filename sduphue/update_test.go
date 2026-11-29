package sduphue

import (
	"slices"
	"testing"

	"github.com/openhue/openhue-go"
)

func ref(id string, rtype openhue.ResourceIdentifierRtype) openhue.ResourceIdentifier {
	return openhue.ResourceIdentifier{Rid: &id, Rtype: &rtype}
}

func TestRoomLightIDsMapsDevicesToLights(t *testing.T) {
	hueDevices := map[string]openhue.DeviceGet{
		"dev-lamp":   {Services: &[]openhue.ResourceIdentifier{ref("light-1", openhue.ResourceIdentifierRtypeLight), ref("zb-1", openhue.ResourceIdentifierRtypeZigbeeConnectivity)}},
		"dev-strip":  {Services: &[]openhue.ResourceIdentifier{ref("light-2", openhue.ResourceIdentifierRtypeLight), ref("light-3", openhue.ResourceIdentifierRtypeLight)}},
		"dev-switch": {Services: &[]openhue.ResourceIdentifier{ref("button-1", openhue.ResourceIdentifierRtypeButton)}},
	}
	room := openhue.RoomGet{Children: &[]openhue.ResourceIdentifier{
		ref("dev-lamp", openhue.ResourceIdentifierRtypeDevice),
		ref("dev-strip", openhue.ResourceIdentifierRtypeDevice),
		ref("dev-switch", openhue.ResourceIdentifierRtypeDevice),
		ref("light-4", openhue.ResourceIdentifierRtypeLight),
		ref("dev-unknown", openhue.ResourceIdentifierRtypeDevice),
	}}

	got := roomLightIDs(room, lightIDsByDevice(hueDevices))
	slices.Sort(got)
	want := []string{"light-1", "light-2", "light-3", "light-4"}
	if !slices.Equal(got, want) {
		t.Errorf("roomLightIDs = %v, expected %v", got, want)
	}

	if got := roomLightIDs(openhue.RoomGet{}, nil); len(got) != 0 {
		t.Errorf("room without children gave %v, expected none", got)
	}
}
