---
id: contract-028afff8-rotate-signer-before-migrating
format: 2
title: NFT signed mint stops if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  code: bytecode
  code_url: https://etherscan.io/address/0x028afff82dbeff31aac93d60c2d93e09b839fb8d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7f8fa5974b31b15494750073ec03ccbaac2dd522'
value:
  usd: 58
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the owner's account, which is the signer today, moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  has: 5b6000600187878787604051600081526020016040526040516126e99493929190612c06565b6020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to the precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  has: 5b6115e83382612047565b600f546201000090046001600160a01b0390811691161461161b57
  says: the signed mint recovers a signature over the caller and continues only if it equals the signer stored in
    slot 0x0f
  for:
  - evidence-1
  - justification
  - what
- id: mintsel
  bytecode: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  has: 5b6103a9610740366004612a5d565b61153e56
  says: selector 0xc111fb91 is dispatched, without a callvalue check, to the signed mint at 0x153e
  for:
  - what
- id: erc721
  bytecode: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  has: 6380ac58cd
  says: the contract declares the ERC-721 interface
  for:
  - what
- id: setsigner
  bytecode: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  has: 5b6110cf611a38565b6001600160a01b03166110e061126b565b6001600160a01b031614
  says: setSigner first requires msg.sender to be the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selset
  bytecode: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  has: 5b600f80546001600160a01b03909216620100000262010000600160b01b031990921691909117905556
  says: setSigner then writes the new signer into bytes 2-21 of slot 0x0f
  for:
  - action
  - evidence-2
- id: signer
  call: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  fn: signer()(address)
  is: '0x7f8fa5974b31b15494750073ec03ccbaac2dd522'
  says: the stored signer is the owner's account
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  fn: owner()(address)
  is: '0x7f8fa5974b31b15494750073ec03ccbaac2dd522'
  says: the owner, who can replace the signer
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0x7f8fa5974b31b15494750073ec03ccbaac2dd522'
  is: empty
  says: the owner and signer account has no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x7f8fa5974b31b15494750073ec03ccbaac2dd522'
  min: 149
  says: the owner account has sent at least 149 transactions, so its key is live
  for:
  - evidence-2
- id: flag
  call: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  data: '0xba11ecde'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the flag that gates the signed mint is off
  for:
  - evidence-3
  - what
- id: flagcheck
  bytecode: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  has: 5b600b5460ff1661157f57
  says: the signed mint reverts unless byte 0 of slot 0x0b is set
  for:
  - evidence-3
  - what
- id: toggle
  bytecode: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  has: 5b61180e611a38565b6001600160a01b031661181f61126b565b6001600160a01b0316146118455760405162461bcd60e51b81526004016109b490613201565b600b805460ff19811660ff90911615179055
  says: an owner-only function flips byte 0 of slot 0x0b
  for:
  - evidence-3
  - what
- id: supply
  call: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  fn: totalSupply()(uint256)
  is: 16
  says: 16 tokens are minted
  for:
  - evidence-3
- id: cap
  storage: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  slot: '0xc'
  is: 1111
  says: the cap in slot 0x0c is 1,111 tokens
  for:
  - evidence-3
- id: capcheck
  bytecode: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  has: 5b600c54600f5460ff166115b6610a72565b6115c091906136d7565b111561
  says: the signed mint compares the supply plus the mint count with the cap in slot 0x0c
  for:
  - evidence-3
- id: withdraw
  bytecode: '0x028afff82dbeff31aac93d60c2d93e09b839fb8d'
  has: 5b610be3611a38565b6001600160a01b0316610bf461126b565b6001600160a01b031614610c1a5760405162461bcd60e51b81526004016109b490613201565b47
  says: withdraw requires msg.sender to be the owner, then reads the contract's balance
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-028afff8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT contract, judged from bytecode (candidate): the signed mint reverts unless ECDSA
    recovers the stored signer (the owner''s account, no code), no ERC-1271; the owner replaces it with setSigner.
    The signed mint is off at the block and the owner can turn it on (dormant, not closed); a separate unsigned
    public mint is open. A migration notice: INFORMATIONAL PQ-17 (was LOW). No corrections by the reader; refuter
    agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passed at block 26438999: mint recovers via ecrecover vs signer in slot 0x0f (compare), signer==owner with no code, owner-only setSigner and flag toggle, flag off, 16/1111"
  claims: "1f50b1d2ca059ff2be583f6bc719d38d242ad7fadafec0e74195815de93bea05"
related: []
---

## What happens

This NFT contract lets a buyer mint with an ECDSA signature of the buyer's address by a stored signer, now the owner's account. If that account takes real code, its signatures fail until the owner sets a new signer; an EIP-7702 delegation still works. The signed mint is off; the owner can open it.

## Evidence

- The [contract's code](https://etherscan.io/address/0x028afff82dbeff31aac93d60c2d93e09b839fb8d#code) recovers the signature with all remaining gas and reverts unless it matches the stored signer.
- Its [owner](https://etherscan.io/address/0x7f8fa5974b31b15494750073ec03ccbaac2dd522), an account without code, is also the signer and can replace it with setSigner.
- The [signed mint](https://etherscan.io/address/0x028afff82dbeff31aac93d60c2d93e09b839fb8d#code) is off; 16 of 1,111 tokens are minted, and the owner can switch it on.

## Reviewer notes

### Mechanism

Selector 0xc111fb91 (payable, takes bytes) jumps to 0x153e: it requires tx.origin == msg.sender, the flag in byte 0 of slot 0x0b (getter 0xba11ecde), that the caller has not minted yet (mapping at slot 0x10), and totalSupply plus the per-mint count (byte 0 of slot 0x0f) not above the cap in slot 0x0c. It then hashes the caller's address (abi.encodePacked), wraps it as an eth_sign message, recovers with OpenZeppelin ECDSA (staticcall to address 1 with all remaining gas; a zero result reverts), and requires the result to equal the signer in bytes 2-21 of slot 0x0f (signer(), 0x238ac933). It then takes the price from slot 0x0d, refunds any excess, marks the caller and mints. setSigner(address) (0x6c19e783) writes that signer, gated by msg.sender == owner (slot 8). 0xca3cb522 flips the flag, owner only. withdraw() is owner only. Under EIP-8151 a signer whose account has real code recovers nothing, so the mint reverts until the owner sets another signer; the owner acts by direct call, so it can still do that after its own account takes code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the only EXTCODESIZE serves the ERC-721 receiver check.
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS, so EIP-8151's higher price breaks nothing by itself.
- Ruled out: a closed path: the flag is off at the block, but the owner (an account without code that has sent 149 transactions) can flip it, and 1,095 tokens remain under the cap, which has no setter.
- Ruled out: a proxy or copies: the code is not a proxy and the dossier lists no other address running it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
