// Generated from NRI v193 by generate.py. Do not edit.
// Copyright (c) 2021 NVIDIA CORPORATION. See LICENSE-NRI.txt.

module nri;

struct DrawMeshTasksDesc
{
    uint x;
    uint y;
    uint z;
}

alias CmdDrawMeshTasksFn = fn void(CommandBuffer* command_buffer, DrawMeshTasksDesc* draw_mesh_tasks_desc);
alias CmdDrawMeshTasksIndirectFn = fn void(CommandBuffer* command_buffer, Buffer* buffer, ulong offset, uint draw_num, uint stride, Buffer* count_buffer, ulong count_buffer_offset);

struct MeshShaderInterface
{
    CmdDrawMeshTasksFn cmd_draw_mesh_tasks;
    CmdDrawMeshTasksIndirectFn cmd_draw_mesh_tasks_indirect;
}
