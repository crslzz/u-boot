/* SPDX-License-Identifier: GPL-2.0+ */

#include <config.h>

/*
 * Routine: save_boot_params (called after reset from start.S)
 * Description: save FDT address provided by the prior stage at boot time
 */

.global save_boot_params
save_boot_params:
	/* The prior stage's DTB address can be found in x0 */
#ifdef CONFIG_ARM64
	adrp	x8, fw_dtb_pointer
	add	x8, x8, :lo12:fw_dtb_pointer
	str	x0, [x8]
#else
	ldr	r8, =fw_dtb_pointer
	str	r2, [r8]
#endif

	/* Returns */
	b	save_boot_params_ret
