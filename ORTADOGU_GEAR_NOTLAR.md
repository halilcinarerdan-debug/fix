# z_ortadogu_gear (\z\ortadogu)

`z/ortadogu/` is the addon source tree (P:\z\ortadogu). Build it with pboProject.

## Naming
`uniform_N`, `uniform_N_carrier`, `vest_N`, `headgear_N`, `gloves_N`, `backpack_N`, `nvg_N`.
New classnames are always appended at the end of the lists; existing numbers are never shifted.

## Latest additions
- `uniform_14` (puffer), `headgear_34` (ISIS balaclava)
- Vests, taken from the Insurgent gear workshop mod:

| New name | Original classname |
|---|---|
| `vest_2` | `CTPT_RAV_556_1` |
| `vest_3` | `CTPT_RAV_556_2` |
| `vest_6` | `ANASF_AVS_556_1` |
| `vest_7` | `LBT6094C_545_1_1` |
| `vest_9` | `Condor_545_1` |
| `vest_10` | `AVS_545_1` |

Textures live in `Data/Vests/vest_tex_1` (ANA_Unit_2), `vest_tex_2` (ISIS_2), `vest_tex_3` (ANA_Unit_1).
Paths baked into the p3d files were rewritten with Mikero MoveObject, e.g.
`MoveObject vest_2.p3d ana_unit_2\texs\anavest z\ortadogu\Data\Vests\vest_tex_1`.

`ORTADOGU_RENAME_TABLE.txt` maps the old classnames/paths to the new numbering.
