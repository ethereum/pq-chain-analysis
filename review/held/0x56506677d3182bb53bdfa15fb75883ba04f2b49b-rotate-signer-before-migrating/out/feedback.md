# Sent back by the final reader

Redo: the refuter showed the signed path can be reopened by the factory's admin Safes through diamondCut (an upgrade counts as reopening), so the removal fails; the next author writes a dormant migration notice (feedback.md).

# The refuter's objections

- reopened: live factory admin Safes (0x2b9d5c7f, 3-of-5, nonce 1449) can cut getSignerAddress back into the factory, and the factory, as this diamond's owner, can cut a facet that reopens the sale; the card should be a dormant migration notice naming that reopening path
- disproof-read: the factory's diamondCut is gated by DEFAULT_ADMIN_ROLE (Safes), not by its LibDiamond owner EOA 0xce6a1395, which does not hold the role

# Parts the refuter says do not hold

- disproof: The sale window and the factory's signer lookup are shut at the block, but not for good: the factory's diamondCut (DiamondCutAdminFacet lines 21-26) is gated by DEFAULT_ADMIN_ROLE, held by live 3-of-5 Safes (0x2b9d5c7f, nonce 1449). One Safe call can add getSignerAddress back to the factory, and the factory, as this diamond's LibDiamond owner, can cut a facet into this diamond that resets startTimestamp/duration. Both cuts succeed in eth_call at the block. The author also names the wrong key: the factory's cut is not gated by its LibDiamond owner EOA 0xce6a1395, which lacks the admin role
