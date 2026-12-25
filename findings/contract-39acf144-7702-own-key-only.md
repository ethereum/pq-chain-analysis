---
id: contract-39acf144-7702-own-key-only
format: 2
title: Account logic that trusts only its own key stops if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account itself moves to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39acf144af7169b15b47349b796e2cddece04569'
  code: decompiled
  code_url: code/0xe72778696b0c0b8c0178d72458ec9b6404da575aed44ed399fb41acc376564b8.sol
  copies: 2
  family: '0x2c851ef9c05aa4966a4557ebd76526ea1e4f9a853a8be6541e85e8382a71ae1b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic that checks another key, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x39acf144af7169b15b47349b796e2cddece04569'
  is: delegation
  target: '0xfbbb7c2977b2798a4e4f27048066f9207672c789'
  says: the address is an account with an EIP-7702 delegation to the logic at 0xfbbb7c29
  for:
  - action
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x39acf144af7169b15b47349b796e2cddece04569'
  is: 1
  says: the account has sent no transaction of its own; its one nonce is its delegation
  for:
  - whose
- id: self
  bytecode: '0xfbbb7c2977b2798a4e4f27048066f9207672c789'
  has: 5b5f5f6113258585856114bb565b505073ffffffffffffffffffffffffffffffffffffffff163014
  says: the signature helper recovers the signer and returns whether it equals the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: execsig
  bytecode: '0xfbbb7c2977b2798a4e4f27048066f9207672c789'
  has: 6108a161089a6103208361127e565b8686611318565b6108d7576040517f8baa579f
  says: the signed batch function calls the self-check and reverts with InvalidSignature when it fails
  for:
  - evidence-1
  - what
- id: erc1271
  bytecode: '0xfbbb7c2977b2798a4e4f27048066f9207672c789'
  has: 5b5f6108f6848484611318565b610920577fffffffff00000000000000000000000000000000000000000000000000000000610942565b7f1626
  says: isValidSignature returns the magic value only when the self-check passes
  for:
  - evidence-1
  - what
- id: tx
  tx: '0x8064cd8cb387f4170f4cc6af7d700bb861b4b3b6adf3a9a1c66a9aaf7b88a994'
  to: '0xe3f1a10c08e2ba26ef6be0c532d7d483ad1cbd64'
  ok: true
  says: the relayer's transaction that ran this account's signed batch succeeded
  for:
  - evidence-2
- id: noncelog
  logs: '0x39acf144af7169b15b47349b796e2cddece04569'
  topic: '0xf7a19aa79efe3c5db0b66e68b747f5f5051583678bb06d7b9d2b314b3be8bfd4'
  from: 26284312
  to: 26284312
  count: 1
  says: the account emitted NonceConsumed in that block, as its signed batch path does
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x39acf144af7169b15b47349b796e2cddece04569'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-39acf144, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x39acf144 is an account delegated by EIP-7702 to unverified logic 0xfbbb7c29
    that accepts a signed call batch, or answers an ERC-1271 check, only when the ECDSA signer is the account itself
    (compare with ADDRESS at 0x133e), with no stored key, no code-size fallback and no fixed gas: if the account
    takes this logic as real code those signatures stop counting, while the delegation keeps working, so PQ-20,
    INFORMATIONAL; impact liveness because the account holds nothing at the block. The signed-batch path is live
    (the cited relayed transaction consumed a nonce). Bytecode evidence only, so it stays a candidate. The refuter
    agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node shows a 7702 delegation to 0xfbbb7c29 whose recover helper compares the signer only with ADDRESS, used by the signed batch and isValidSignature; tx ok and NonceConsumed log back the use."
  claims: "da90470df812038cd0cb38ca1f1af82b078479c30b1be63f3e235740f36a2e8a"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: one self-check helper gates the signed batch and ERC-1271 (magic only on self-match), other functions self-call only, relayer use logged; no duplicate."
  claims: "1687badeaee35a926afbc4e286e3d0a500acafa3db0c408ac7323631c0f81b0c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "732849a99f3b4943ad814fbc898bdffde03f13150af52ac710c757bb3a743245"
related: []
---

## What happens

This account runs delegated logic that accepts a signed call batch, or answers a signature check, only when the signature recovers to the account itself. If the account takes this logic as real code, its signatures stop counting; the EIP-7702 delegation it has keeps working.

## Evidence

- The [delegated logic](https://etherscan.io/address/0xfbbb7c2977b2798a4e4f27048066f9207672c789#code) recovers the signer with ECDSA and compares it with the account's own address.
- A relayer [executed](https://etherscan.io/tx/0x8064cd8cb387f4170f4cc6af7d700bb861b4b3b6adf3a9a1c66a9aaf7b88a994) a call batch this account signed; the account consumed a nonce.

## Reviewer notes

### Mechanism

The address holds an EIP-7702 delegation to unverified code at 0xfbbb7c29. Its only recovery is one STATICCALL (offset 0x15f9) in an ECDSA tryRecover helper that forwards all gas. The helper at 0x1318 recovers and returns recovered == ADDRESS. It is used by selector 0x049dbac5 (signed batch: caller must be the executor named in the signed data, a deadline and a nonce are checked, then the signature, reverting 0x8baa579f, then the calls run) and by isValidSignature 0x1626ba7e (returns 0x1626ba7e only on a match). The other state-changing functions (execute 0xe9ae5c53, 0x3f707e6b, approveNative, invalidateNonce) require msg.sender == address(this). No stored key and no ERC-1271 call to another signer exist.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: a second signer: the code has one STATICCALL and the recovered address is compared only with ADDRESS (offset 0x133e); no SLOAD feeds the comparison.
- Ruled out: a break by itself under EIP-8151: the delegation indicator still recovers, and the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount.
- Ruled out: value at stake: the account holds no ETH at the block; the family's value sits at another copy (0x4631fd45), not here.
- Ruled out: the native allowance path (approveNative) lets a spender the account approved by its own call move ETH; it needs no signature and is not a signed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
