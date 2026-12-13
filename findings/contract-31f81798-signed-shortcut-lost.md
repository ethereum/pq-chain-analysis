---
id: contract-31f81798-signed-shortcut-lost
format: 2
title: Dotarium token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the gasless permit stops for a holder with real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31f8179866f10b87f08a956c14c5a377c83efb1a'
  name: "UpstreamCollectiveToken"
  code: verified
  code_url: https://etherscan.io/address/0x04a8db7456603af18bcc19a4eaaf28839e8cef27#code
  proxy_of: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  copies: 27
  family: 524c172f14a70643c7c92ba0d0aaaf40
  upgradeable: 'yes'
  admin: '0xa5836689cb1d1fbfa027259bf19a58e01472b409'
value:
  usd: 1624
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x31f8179866f10b87f08a956c14c5a377c83efb1a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000004a8db7456603af18bcc19a4eaaf28839e8cef27'
  says: the proxy runs the code at 0x04a8db74
  for:
  - what
- id: name
  call: '0x31f8179866f10b87f08a956c14c5a377c83efb1a'
  fn: name()(string)
  args: []
  is: Dotarium
  says: the token is named Dotarium
  for:
  - what
- id: permit-sel
  selector: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an ERC-2612 permit function
  for:
  - what
- id: permit-cmp
  bytecode: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  has: 60006121fd82878787612d66565b9050896001600160a01b0316816001600160a01b03161461226057
  says: permit calls the ECDSA recover routine and continues only if the recovered address equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-msg
  bytecode: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code reverts with ''ERC20Permit: invalid signature'' when the comparison fails'
  for:
  - evidence-1
  - what
- id: ecrecover-gas
  bytecode: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery staticcalls the precompile at address 1 with all remaining gas
  for:
  - what
- id: approve
  bytecode: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  has: 5b600033610c888185856124bb56
  says: approve calls the internal _approve with the caller as owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sel
  selector: '0x04a8db7456603af18bcc19a4eaaf28839e8cef27'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31f81798, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dotarium token behind a proxy (unverified implementation), holder permit: permit accepts a holder''s
    signature only if ECDSA recovers that holder, no code-size or ERC-1271 branch; approve stays direct: migration
    notice, INFORMATIONAL (PQ-19), down from the study''s LOW. A second card covers the member-list isValidSignature
    of the same address. Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares the recovered address with the owner and reverts 'ERC20Permit: invalid signature', then calls _approve (0x24bb); approve calls the same _approve with CALLER; name() is Dotarium"
  claims: "bca0598754a5d541ccaa8e5743e36bfe4b347cc7074ca1ae7d76ba01edabe13d"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the proxy's implementation slot, permit's owner-bound recovery with its invalid-signature revert, the all-gas precompile call and the direct approve are all checked"
  claims: "0c7c732b424a7d2c131f4a915c545f4cdd708e8265b9028775ebee7b13b02e06"
related: []
---

## What happens

The Dotarium token lets a holder approve a spender with a signed permit, which it checks with ECDSA against the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and a direct approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x04a8db7456603af18bcc19a4eaaf28839e8cef27#code) recovers the signer with ECDSA and reverts with "ERC20Permit: invalid signature" unless it is the owner.
- [approve](https://etherscan.io/address/0x04a8db7456603af18bcc19a4eaaf28839e8cef27#code) sets the allowance of the caller itself, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (OpenZeppelin 4 ERC20Permit pattern, read from bytecode). permit (selector 0xd505accf) builds the EIP-712 digest, calls ECDSA.recover (the precompile at 0x01 with all remaining gas, no fixed amount), requires the recovered address to equal the owner argument, else reverts 'ERC20Permit: invalid signature', then calls the internal _approve. approve (0x095ea7b3) dispatches to a routine that calls the same _approve with CALLER as the owner. So the signed path is a shortcut beside a direct one.

### Checks

- Header facts: this address alone, at block 26,438,999; 27 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code in permit: the recovered address is compared directly with the owner, no call to the owner is made on this path.
- Ruled out: a fixed gas amount: the ecrecover staticcall passes GAS, all remaining gas.
- Ruled out: a second recovery in the code: isValidSignature (0x1626ba7e) recovers a 65-byte signature and requires the signer to be in a stored signer mapping (reverts 'Invalid signer'); that is another root issue (stored signer set) for the reader to file separately, not part of this notice.
- Ruled out: a wrong address: the EIP-1967 slot of this proxy points to 0x04a8db7456603af18bcc19a4eaaf28839e8cef27 at the block, and the token is live (name Dotarium, total supply 1,500 tokens, paused() false).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
