module nri @link("NRI");

fn Result get_core_interface(Device* device, CoreInterface* table)
{
    return get_interface(device, "CoreInterface", CoreInterface::size, table);
}
