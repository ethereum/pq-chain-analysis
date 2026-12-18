# The author proposes: not-affected

This address already runs 5,018 bytes of real code. The signature checks at 0x335 and 0x972 require recovery to ADDRESS, which here means the deployment itself. A delegating user’s key would match in that user’s account context only. The separate guard at 0x4f9 also rejects execution at the embedded deployment address even for a self-call. There is no delegation-to-real-code transition here that takes away a holder’s own signature.

# The author's checks, as run

- [ok] deployment: This address already has full runtime code at the pinned block.
    {"code": "0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1", "bytes": 5018, "is": "contract"}
    found: contract, 5,018 bytes
- [ok] self: The signature helper compares the result of 0xaa2 to ADDRESS.
    {"bytecode": "0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1", "has": "0x5b6000306108b68484610aa2565b6001600160a01b031614939250505056"}
    found: present in 5,018 bytes
- [ok] recover: The recovery routine calls precompile 1 using GAS.
    {"bytecode": "0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1", "has": "0x60019060a0016020604051602081039080840390855afa"}
    found: present in 5,018 bytes
- [ok] guard: The guard fails if the caller differs from ADDRESS or ADDRESS equals the embedded deployment address.
    {"bytecode": "0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1", "has": "0x303314158061052f5750306001600160a01b037f0000000000000000000000001b605a7263b68bbe165d7988dd6f0ee4230cf1a116145b8061053b5750805460ff165b8061054d57"}
    found: present in 5,018 bytes
- [ok] reject: A true failure flag skips further conditions and reaches the revert at 0x630.
    {"bytecode": "0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1", "has": "0x506001600160a01b038916155b8061056a57506001600160a01b0389163014801561056a57508515155b80610573575082155b8061058e5750600083815260018201602052604090205460ff165b806105a1575042826001600160401b0316105b806105bf57506105b34261012c6112e7565b826001600160401b0316115b806106005750306001600160a01b037f00000000000000000000000031cc0182f00a3e7ab6f2f31fd1716bcc5fcc622116146105fc578315610600565b8315155b80610613575061061084896112e7565b47105b156106315760405163efde6dcf60e01b815260040160405180910390fd"}
    found: present in 5,018 bytes
- [ok] validation: Signature validation calls the self comparison and branches on its result.
    {"bytecode": "0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1", "has": "0x5b600061034183836108a9565b610353576001600160e01b031961035c565b630b135d3f60e11b"}
    found: present in 5,018 bytes
- [ok] operation: The operation check uses the same comparison and returns 1 on failure.
    {"bytecode": "0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1", "has": "0x6108a992505050565b61098557600161035c565b5060"}
    found: present in 5,018 bytes
