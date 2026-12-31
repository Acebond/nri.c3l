module nri @link("NRI");

fn Result get_core_interface(Device* device, CoreInterface* table)
{
    return get_interface(device, "CoreInterface", CoreInterface::size, table);
}

fn Result get_helper_interface(Device* device, HelperInterface* table)
{
    return get_interface(device, "HelperInterface", HelperInterface::size, table);
}

fn Result get_swap_chain_interface(Device* device, SwapChainInterface* table)
{
    return get_interface(device, "SwapChainInterface", SwapChainInterface::size, table);
}
