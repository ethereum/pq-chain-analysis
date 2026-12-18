# The author proposes: not-affected

This deployment already has 2,470 bytes of real code. Its signed batch requires a nonzero signer equal to the executing address. Here that is the contract itself, not a delegating account that can migrate. The batch increments the nonce before making calls and the nonce is still zero, so no batch has completed here. An account delegating to this implementation would check its own address and keep its own nonce. Taking this logic as real code would be a separate migration decision for that account.

# The author's checks, as run

- [ok] runtime: The deployed runtime is real code, not an EIP-7702 delegation.
    {"code": "0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441", "is": "contract", "bytes": 2470}
    found: contract, 2,470 bytes
- [ok] dispatch: The dispatcher exposes the slot zero getter and the batch entry.
    {"bytecode": "0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441", "has": "0x80637336f24b14610036578063a87ec6d71461005c575f80fd5b3661003257005b5f80fd5b348015610041575f80fd5b5061004a5f548156"}
    found: present in 2,470 bytes
- [ok] nonce: The batch nonce at the deployed address remains zero.
    {"call": "0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441", "data": "0x7336f24b", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] recover: The batch calls recovery at address one with available gas.
    {"bytecode": "0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441", "has": "0x60019060a0016020604051602081039080840390855afa"}
    found: present in 2,470 bytes
- [ok] self: The recovered signer must be nonzero and equal ADDRESS to reach the batch.
    {"bytecode": "0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441", "has": "0x6001600160a01b0381161580159061024f57506001600160a01b03811630145b61028557"}
    found: present in 2,470 bytes
- [ok] increment: The successful branch stores the incremented nonce in slot zero before the call loop.
    {"bytecode": "0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441", "has": "0x5b610290876001610844565b5f9081555b8a81101561039d57"}
    found: present in 2,470 bytes
- [ok] match: The submitted nonce must match slot zero.
    {"bytecode": "0x3dfc60ac281b6f92e5aaeb804b80a9198d58a441", "has": "0x5b5f5484146100be57"}
    found: present in 2,470 bytes
