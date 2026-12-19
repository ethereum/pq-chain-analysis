---
id: contract-9a3d4f76-rotate-signer-before-migrating
format: 2
title: Clout Cats pre-sale signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the pre-sale signer moves to real code; the owner can replace that key with setSignerAddress.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  code: bytecode
  code_url: https://etherscan.io/address/0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the pre-sale signer with setSignerAddress before reopening the pre-sale or moving that signer to
  real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  fn: name()(string)
  is: Clout Cats
  says: the token's name is Clout Cats
  for:
  - what
- id: ecrecover
  bytecode: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  has: 5b6020604051602081039080840390855afa
  says: the mint recovers a signature with the precompile and forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  has: 600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the address in storage slot 4
  for:
  - evidence-1
  - justification
  - what
- id: signerslot
  storage: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  slot: '0x4'
  is: '0x000000000000000000000000ba5ccc977a49f65b3636726a5d13be24830372c0'
  says: slot 4 holds the signer address
  for:
  - evidence-1
  - what
- id: signereoa
  code: '0xba5ccc977a49f65b3636726a5d13be24830372c0'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0xba5ccc977a49f65b3636726a5d13be24830372c0'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: setsigner
  selector: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  fn: setSignerAddress(address)
  says: the contract has the setSignerAddress function
  for:
  - action
  - justification
- id: ownergate
  call: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  fn: setSignerAddress(address)
  args:
  - '0xba5ccc977a49f65b3636726a5d13be24830372c0'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller that is not the owner cannot set the signer
  for:
  - action
  - justification
- id: ownerlive
  nonce: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
  - justification
  - what
- id: windowslot
  storage: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  slot: '0x3'
  is: '0x61e351f061e343e0000001c1f312133fe779fe8a2e2e66198fa3075dbab66b27'
  says: slot 3 holds the pre-sale end, the start, the supply count and the owner
  for:
  - what
- id: presaleoff
  call: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  data: '0x1f0234d8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the pre-sale is not active at the block
  for:
  - what
- id: presalerevert
  call: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  data: '0xcc21f485000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Pre-sale is not active.
  says: a pre-sale mint reverts at the block because the window is closed
  for:
  - what
- id: publicon
  call: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  data: '0x0fcf2e75'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the public sale is active at the block
  for:
  - what
- id: startsetter
  bytecode: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  has: 5b80600360186101000a81548163ffffffff021916908363ffffffff1602179055
  says: an owner-gated function writes the pre-sale start
  for:
  - what
- id: endsetter
  bytecode: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  has: 5b806003601c6101000a81548163ffffffff021916908363ffffffff1602179055
  says: an owner-gated function writes the pre-sale end
  for:
  - what
- id: txpresale
  tx: '0xd7cc3645668a5134c5089f876b6cb8ea77ce09d451dce0db50bc9c4ca90523f0'
  to: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  ok: true
  says: a pre-sale mint with a signature succeeded in January 2022
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
  - what
- id: startgate
  call: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  data: '0x40fa89d90000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller that is not the owner cannot set the pre-sale start
  for:
  - what
- id: endgate
  call: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  data: '0x9039903c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller that is not the owner cannot set the pre-sale end
  for:
  - what
- id: publicmint
  call: '0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6'
  data: '0x892f5f6f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Not enough ether.
  says: a public mint passes the sale and count checks with no signature; only payment is missing
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9a3d4f76, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Clout Cats pre-sale signer must rotate its key before moving to real code. Clout Cats lets wallets
    mint in its pre-sale when one stored key has signed for them. If that signer''s account moves to real code,
    its signatures stop counting; an EIP-7702 delegation keeps working. The pre-sale ended in January 2022 but the
    owner can reopen it; public minting needs no signature. Replace the pre-sale signer with setSignerAddress before
    reopening the pre-sale or moving that signer to INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter
    agree.'
related: []
---

## What happens

Clout Cats lets wallets mint in its pre-sale when one stored key has signed for them. If that signer's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The pre-sale ended in January 2022 but the owner can reopen it; public minting needs no signature.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0x9a3d4f76aa851fc35ef3eb05f48ed0d6e09ee8c6#code): the pre-sale mint recovers one signature and compares it with the stored signer.
- [Pre-sale mint with a signature](https://etherscan.io/tx/0xd7cc3645668a5134c5089f876b6cb8ea77ce09d451dce0db50bc9c4ca90523f0), January 2022.

## Reviewer notes

### Mechanism

The pre-sale mint (selector 0xcc21f485: v, r, s, count) first requires the pre-sale window to be open, then recovers an address from (v, r, s) over a hash of the caller with the ecrecover precompile, forwarding all gas, and requires it to equal the address in storage slot 4; otherwise it reverts 'Not whitelisted.'. Slot 4 is set only by setSignerAddress (0x046dc166), gated to the owner in slot 3. The window (start, end) is slot 3 bytes 24-27 and 28-31, set by two owner-only functions (0x40fa89d9 start, 0x9039903c end); the active check reads both. At the block the end (1642287600, 2022-01-18) has passed, so the mint reverts 'Pre-sale is not active.'; the public sale is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the signer is never asked as a contract; the compare is a plain address equality on the recovered value.
- Ruled out: Fixed gas: the recovery gets all gas (GAS before STATICCALL), so no gas fault.
- Ruled out: Closed for good: the owner is a live EOA (nonce 394) and both window setters are owner-only, so the pre-sale can reopen.
- Ruled out: Signer already real code: it is an account with no code and no transaction sent (nonce 0).
- Ruled out: Funds: the contract holds no ETH at the block.
- Ruled out: Direct path: the public mint (0x892f5f6f) takes no signature and is open at the block, so the pre-sale signature is not the only way to mint now.

### Questions

- Who holds the pre-sale signer key 0xba5ccc97…? The chain does not say (its account has sent nothing); a reader may know the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
