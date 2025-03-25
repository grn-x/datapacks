import math

num_rings = 6  # Number of concentric rings to fill the circle
arrows_per_ring = [8, 16, 24, 32, 40, 48]  # Number of arrows in each ring
radius_step = 1  # Distance between each ring


def generate_arrowstorm_commands(num_rings, arrows_per_ring, radius_step):
    commands = []

    for ring in range(num_rings):
        radius = (ring + 1) * radius_step
        num_arrows = arrows_per_ring[ring]
        angle_step = (2 * math.pi) / num_arrows

        for i in range(num_arrows):
            angle = i * angle_step
            motion_x = round(radius * math.cos(angle), 3)
            motion_z = round(radius * math.sin(angle), 3)
            command = (
                f"execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ "
                f"{{Motion:[{motion_x},-10.0,{motion_z}],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}}"
            )
            commands.append(command)

    return commands


commands = generate_arrowstorm_commands(num_rings, arrows_per_ring, radius_step)
for cmd in commands:
    print(cmd)
