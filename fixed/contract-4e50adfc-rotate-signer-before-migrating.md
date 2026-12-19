---
id: contract-4e50adfc-rotate-signer-before-migrating
format: 2
title: Wallet module stops relaying for owners whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a wallet owner moves its own account to real code; an EIP-7702 delegation keeps
  working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e50adfc953551286bbd7fee2b2b846d1d227394'
  code: bytecode
  code_url: https://etherscan.io/address/0x4e50adfc953551286bbd7fee2b2b846d1d227394#code
  proxy_of: '0x7cd62b0258cc51ca988cafc6ff0597516c844b03'
  copies: 2
  family: 3edf4ec9084ec0fdf8555b84157a806d
  upgradeable: 'yes'
  admin: '0x6d62b26314db5a64359ba5b4e25d75d6f3b3f85a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 34
impact: liveness
action: Warn wallet owners to keep their owner key free of real code, or upgrade execute to ask owners with code
  via ERC-1271.
evidence_level: executed
checks:
- id: tx
  tx: '0x0a0b15cb990bae79b1ac9ca0d38af5b4ff69a03b02d30a03321c1ffdaf776c1b'
  to: '0xea01f26c748e86ec39d74671dc57b1e685043818'
  ok: true
  says: the real transaction that relayed an owner-signed swap through this module succeeded
  for:
  - evidence-1
- id: wallet-owner
  call: '0xf8ed85f323aeed593278b0d9d4600989bc59c49a'
  fn: owner()(address)
  is: '0x15a19feb4109cfae40ec1f548ed9e234c94b4984'
  says: the wallet's owner is the address the real transaction recovered
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: owner-eoa
  code: '0x15a19feb4109cfae40ec1f548ed9e234c94b4984'
  is: empty
  says: the wallet owner is a plain key account with no code
  for:
  - whose
- id: authorized
  call: '0xf8ed85f323aeed593278b0d9d4600989bc59c49a'
  fn: authorized(address)(bool)
  args:
  - '0x4e50adfc953551286bbd7fee2b2b846d1d227394'
  is: true
  says: the user's wallet authorises this module to act on it
  for:
  - whose
- id: required
  call: '0x4e50adfc953551286bbd7fee2b2b846d1d227394'
  data: '0x3b73d67f000000000000000000000000f8ed85f323aeed593278b0d9d4600989bc59c49a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c4e92bdbf8000000000000000000000000f8ed85f323aeed593278b0d9d4600989bc59c49a000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000023086b56900000000000000000000000000000000000000000000000000000000012a0a39000000000000000000000000aaaebe6fe48e54f431b0c390cfaf0b017d09d42d0000000000000000000000000000000000000000000000000000000003e6d98800000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the relayed swap needs one signature, the owner's
  for:
  - what
- id: reject
  call: '0x4e50adfc953551286bbd7fee2b2b846d1d227394'
  data: '0xaacaaf88000000000000000000000000f8ed85f323aeed593278b0d9d4600989bc59c49a00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c4e92bdbf8000000000000000000000000f8ed85f323aeed593278b0d9d4600989bc59c49a000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000023086b56900000000000000000000000000000000000000000000000000000000012a0a39000000000000000000000000aaaebe6fe48e54f431b0c390cfaf0b017d09d42d0000000000000000000000000000000000000000000000000000000003e6d9880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417d5c11dbec128ffc461b449d0afe8f5c10816a53f4cd007c09525bc8fb01b979472893fb58564e562ce87704bdc04e6351cf06b849ed32bf111afd24197b96761c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'RM: Invalid signatures'
  says: execute with the same swap signed by a key that is not the owner reverts at the signature check
  for:
  - evidence-2
  - what
- id: owner-sig-passes
  call: '0x4e50adfc953551286bbd7fee2b2b846d1d227394'
  at: 26339340
  data: '0xaacaaf88000000000000000000000000f8ed85f323aeed593278b0d9d4600989bc59c49a00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000009502f900000000000000000000000000000000000000000000000000000000000000c5c1000000000000000000000000000000000000000000000000000000000000000c4e92bdbf8000000000000000000000000f8ed85f323aeed593278b0d9d4600989bc59c49a000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000023086b56900000000000000000000000000000000000000000000000000000000012a0a39000000000000000000000000aaaebe6fe48e54f431b0c390cfaf0b017d09d42d0000000000000000000000000000000000000000000000000000000003e6d9880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410667ac74f552e0456f0be1d37d28cf7ca075b2ed50f74724db29cbfc9ad388e658271bc8d9e7f6d6056e6e3ea82a8b73fb9520de67832d2077ad358b6e6053ad1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'RM: Transaction execution failed'
  says: the owner's real signature on the same call passes the signature check and fails only later, on the swap
    itself
  for:
  - what
- id: invalid-str
  bytecode: '0x7cd62b0258cc51ca988cafc6ff0597516c844b03'
  has: 524d3a20496e76616c6964207369676e617475726573
  says: 'the module''s code holds the revert text "RM: Invalid signatures"'
  for:
  - evidence-2
- id: via-execute
  bytecode: '0x7cd62b0258cc51ca988cafc6ff0597516c844b03'
  has: 524d3a206d7573742062652063616c6c65642076696120657865637574652829
  says: 'the module''s functions refuse callers other than execute ("RM: must be called via execute()")'
  for:
  - what
- id: no1271
  selector: '0x7cd62b0258cc51ca988cafc6ff0597516c844b03'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the module never asks a signer through ERC-1271
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271-legacy
  selector: '0x7cd62b0258cc51ca988cafc6ff0597516c844b03'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - action
  - evidence-2
  - justification
  - what
- id: padmin-of
  call: '0x6d62b26314db5a64359ba5b4e25d75d6f3b3f85a'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x4e50adfc953551286bbd7fee2b2b846d1d227394'
  is: '0x6d62b26314db5a64359ba5b4e25d75d6f3b3f85a'
  says: this admin contract is the proxy's admin and can upgrade it
  for:
  - action
- id: padmin-owner
  call: '0x6d62b26314db5a64359ba5b4e25d75d6f3b3f85a'
  fn: owner()(address)
  is: '0xd33814c56fdacdc7f084a5443d600ee5464452e7'
  says: the proxy admin is owned by 0xd338…52e7
  for:
  - action
- id: admin-key
  nonce: '0xd33814c56fdacdc7f084a5443d600ee5464452e7'
  is: 5232
  says: the admin owner has sent 5,232 transactions, so it is a live key
  for:
  - action
- id: admin-eoa
  code: '0xd33814c56fdacdc7f084a5443d600ee5464452e7'
  is: empty
  says: the admin owner is a plain key account
  for:
  - action
- id: set-owner
  call: '0xf8ed85f323aeed593278b0d9d4600989bc59c49a'
  fn: setOwner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'BW: msg.sender not an authorized module'
  says: the wallet's owner can be changed only by one of the wallet's authorised modules
  for:
  - notes
- id: modules
  call: '0xf8ed85f323aeed593278b0d9d4600989bc59c49a'
  fn: modules()(uint256)
  is: 7
  says: the wallet has seven authorised modules
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4e50adfc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wallet module proxy (unverified implementation, live upgrade admin): execute runs a wallet''s swaps
    and transfers only when the recovered address equals wallet.owner() ("RM: Invalid signatures"), no ERC-1271.
    PQ-17, INFORMATIONAL. Correction by the reader before the refuter: the author''s replay checks cited runs that
    the published replay record lacks; I dropped them and reworded the second Evidence bullet to the real relayed
    swap only. The refuter agreed on every part and found that none of the wallet''s six relayer modules gives the
    owner a direct path; impact stays liveness only while it is open which module can change the wallet''s owner
    (the card''s first question), and would be funds-locked if none can.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eth_calls show a non-owner signature reverts 'RM: Invalid signatures' while wallet.owner()'s passes; implementation has no 1271 selector (1626ba7e, 0b135d3f, 20c13b0b)"
  claims: "2e195f5f929d9fc1ec1f191dfafb58ea12e55916cd3af9cc9fd62241fe1f08d6"
related: []
---

## What happens

This wallet module swaps and moves a wallet's tokens when the wallet owner's ECDSA signature reaches it through execute. It refuses a signature from any other key. An owner whose account takes real code can no longer sign here; an EIP-7702 delegation keeps working.

## Evidence

- A [real relayed swap](https://etherscan.io/tx/0x0a0b15cb990bae79b1ac9ca0d38af5b4ff69a03b02d30a03321c1ffdaf776c1b) through this module carried the wallet owner's signature and succeeded.
- The [module's code](https://etherscan.io/address/0x7cd62b0258cc51ca988cafc6ff0597516c844b03#code) refuses other keys with "RM: Invalid signatures" and never asks a signer by ERC-1271.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose admin contract is owned by a live EOA. execute(wallet, data, nonce, signatures, gasPrice, gasLimit) checks that data targets the wallet, asks getRequiredSignatures (one owner signature for the module's functions, read for the wallet of the real transaction), recovers each 65-byte signature with ecrecover and compares the first with wallet.owner(); a mismatch reverts with "RM: Invalid signatures". It then calls itself with data; the swap, approve and transfer functions refuse any caller but the module ("RM: must be called via execute()") and act through the wallet's invoke. A random key's signature on the real call reverts at the signature check; the owner's own signature on it passes that check and fails later on price. The wallet's owner is stored in the wallet and setOwner there is open only to the wallet's authorised modules.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the module's code.
- Ruled out: a break with nobody migrating: the recovery is not given a fixed gas amount.
- Ruled out: a direct call to the module's functions without a signature: they revert unless the module calls itself ("RM: must be called via execute()").
- Ruled out: an unused implementation: this proxy address made the real relayed swap in block 26,339,341 and is authorised by that wallet.
- Ruled out: key state: the recovered owner 0x15a1…4984 has no code at the block and is the wallet's owner.
- Ruled out: other steps of the cited transaction checking the same signer: the rest is a flash loan and Uniswap swaps by the sender's own contract; only this module checks the owner's signature.
- Ruled out: the family's other address is not reviewed here.

### Questions

- Which of the wallet's seven authorised modules can call the wallet's setOwner, and whose signatures does it need, so that an owner can hand the wallet to a new key before migrating?
- Can an owner act on its wallet by a direct call through another module, so that only this signed path is lost and nothing is locked?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
