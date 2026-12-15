# Sent back by the final reader

The second refuter objected to the removal: the initializer slot is zero at the block and initialize(address,address,address) succeeds from an arbitrary address, so a caller becomes manager and can set upload signers with changeSigners; the signed path is therefore dormant rather than closed, and the row is a PQ-17 notice. The first refuter had agreed with the removal, so the two disagree; the fresh author should write the card the refuter's checks support, stating the dormancy and naming the proxy 0xa596abad907afd1424c83bfb4475e9aa4bce3d24 as the address in use with its own row.

# The refuter's objections

- disproof: the implementation's Initializable slot 2 is 0 and initialize(address,address,address) succeeds from an arbitrary address at the block; the caller becomes manager, can set uploadSigners with changeSigners, and the PQ-17 signed path is dormant, not closed; the row should be a dormant INFORMATIONAL PQ-17 notice, not a removal.
- disproof-read: the author's zero-state reads hold, but they do not show initialize cannot run; the open initializer at this address was not checked.

# Parts the refuter says do not hold

- disproof: The implementation is uninitialized at the block (Initializable slot 2 is 0) but not closed: initialize(address,address,address) succeeds from an arbitrary address, granting DEFAULT_ADMIN_ROLE and MANAGER_ROLE to the manager argument; the manager can call changeSigners to add uploadSigners, and validateUploadSignature checks their ECDSA signatures. The address can be set up directly and the signed path opened, so it should be a dormant INFORMATIONAL PQ-17 notice, not a removal.
