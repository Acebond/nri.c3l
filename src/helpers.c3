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

fn Result get_descriptor_heap_interface(Device* device, DescriptorHeapInterface* table)
{
    return get_interface(device, "DescriptorHeapInterface", DescriptorHeapInterface::size, table);
}

fn Result get_streamer_interface(Device* device, StreamerInterface* table)
{
    return get_interface(device, "StreamerInterface", StreamerInterface::size, table);
}

fn Result get_loader_interface(Device* device, LoaderInterface* table)
{
    return get_interface(device, "LoaderInterface", LoaderInterface::size, table);
}

fn Result get_sparse_interface(Device* device, SparseInterface* table)
{
    return get_interface(device, "SparseInterface", SparseInterface::size, table);
}

fn Result get_mesh_shader_interface(Device* device, MeshShaderInterface* table)
{
    return get_interface(device, "MeshShaderInterface", MeshShaderInterface::size, table);
}

fn Result get_ray_tracing_interface(Device* device, RayTracingInterface* table)
{
    return get_interface(device, "RayTracingInterface", RayTracingInterface::size, table);
}
