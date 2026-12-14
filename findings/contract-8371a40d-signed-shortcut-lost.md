---
id: contract-8371a40d-signed-shortcut-lost
format: 2
title: This token's holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: An account that takes real code loses the signed approve; the direct approve call still works, so
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  code: bytecode
  code_url: https://etherscan.io/address/0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d#code
  copies: 2
  family: 745fb32b94af64a42959f88f79b772cd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts will take real code that permit stops for them and that a direct approve call
  keeps working.
evidence_level: bytecode
checks:
- id: deployed
  code: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  is: contract
  bytes: 6803
  says: the address runs its own 6,803 bytes of code, not a proxy
  for:
  - notes
- id: impl-slot
  storage: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so this address is not a proxy
  for:
  - notes
- id: permit-fn
  selector: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the ERC-2612 permit function
  for:
  - what
- id: approve-fn
  selector: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  fn: approve(address,uint256)
  says: the deployed code has the direct approve function
  for:
  - evidence-2
  - what
- id: no-1271-32
  selector: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the deployed code
  for:
  - evidence-1
  - what
- id: no-1271-bytes
  selector: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the deployed code
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  has: 60015afa
  says: the code calls the recovery precompile at 0x01 with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-typehash
  bytecode: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the permit digest uses the EIP-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: permit-low-s
  bytecode: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the ECDSA check rejects s above the secp256k1 half-order
  for:
  - notes
- id: permit-probe
  call: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  data: '0xd505accf00000000000000000000000094bf52e06bc663799dbd1ab343dbc9c58f01da4800000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006afe9627000000000000000000000000000000000000000000000000000000000000001c6f5ccbe9a57b57fa6b3793a45ee247d714d507f01eaa1675237c9841a14803f96a587264455499537fab783348e94021153f5f6f2915ba0cc7eae2be22ba218c'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a permit signed by a fresh key is accepted at the block from a third party
  for:
  - evidence-3
  - what
- id: permit-wrong-owner
  call: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  data: '0xd505accf000000000000000000000000333333333333333333333333333333333333333300000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006afe9627000000000000000000000000000000000000000000000000000000000000001c6f5ccbe9a57b57fa6b3793a45ee247d714d507f01eaa1675237c9841a14803f96a587264455499537fab783348e94021153f5f6f2915ba0cc7eae2be22ba218c'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x4b800e46'
  says: the same signature under another holder reverts ERC2612InvalidSigner
  for:
  - evidence-1
  - evidence-3
  - what
- id: approve-probe
  call: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '999'
  from: '0x2222222222222222222222222222222222222222'
  is: 'true'
  says: a plain address approves directly at the block and gets true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the token has a total supply at the block
  for:
  - notes
- id: domain
  call: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0x26ee3f55492c85cbd731f83054358e703118343882aa100f161db81a5e12f121'
  says: the EIP-712 domain separator is set for this chain and address
  for:
  - notes
- id: nonces
  call: '0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d'
  fn: nonces(address)(uint256)
  args:
  - '0x94bF52e06BC663799dbD1aB343DbC9C58f01da48'
  is: '0'
  says: the fresh key used in the permit probe has nonce zero at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8371a40d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An unverified 6,803-byte token with one signature path: an OpenZeppelin EIP-2612 permit whose single
    STATICCALL to 0x01 recovers the signer and requires it to equal the owner argument, with neither ERC-1271 selector
    in the code, while approve acts for the caller. A holder whose account takes real code loses the signed approval
    and an EIP-7702 delegation keeps it: a migration notice, INFORMATIONAL under PQ-19. The token''s name and symbol
    are empty on chain, so the card calls it unnamed, and its value is the registry''s ETH-and-priced-tokens figure;
    the Uniswap V3 position it owns is named in the notes, not claimed as value. The card is bytecode evidence and
    stays a candidate. The refuter agreed on every part, re-reading the recovery site, the permit body and the absent
    selectors, and the filing check accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only recovery is the 0x01 STATICCALL at pc 6589 and must equal the owner named in the call (mismatch 0x4b800e46); no ERC-1271 selector; approve returns true at the block."
  claims: "a17df78ff9eb2d2299b786eb0ce2e236f4aaed620c379066ec462e2810d0e729"
related: []
---

## What happens

This token lets a holder approve a spender by an off-chain ECDSA permit or by approve. Permit recovers the signer with the recovery precompile and requires the holder named in the call. An account that takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d#code) recovers the signer with the ECDSA precompile and reverts unless it is the holder named in the call; neither ERC-1271 selector is in the code.
- [approve](https://etherscan.io/address/0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d#code) sets the caller's own allowance with no signature, so the same act stays open.
- [A permit signed by a fresh key](https://etherscan.io/address/0x8371a40d516796f8cb0be935c5f1cdf6b4b9477d#code) is accepted at the block, and the same signature under another holder reverts.

## Reviewer notes

### Mechanism

Selector 0xd505accf (permit) dispatches to pc 1579. It requires 0xe4 bytes of calldata, reverts ERC2612ExpiredSignature (0x62791302) when deadline < block.timestamp, reads and increments nonces[owner], and builds keccak256(0x1901 | DOMAIN_SEPARATOR | keccak256(Permit typehash | owner | spender | value | nonce | deadline)) with the EIP-2612 typehash 0x6e71edae... (pc 1690). The ECDSA helper at pc 6512 rejects s above the half-order (pc 6516), STATICCALLs 0x01 with all remaining gas (60015afa, pc 6589) and returns InvalidSignature on a zero result (thrown as ECDSAInvalidSignature). permit compares the recovered address with the owner argument (pc 1834-1849), reverts ERC2612InvalidSigner (0x4b800e46) on a mismatch, and on success writes allowance[owner][spender] through the shared write at pc 6351 and logs Approval. approve (0x095ea7b3, pc 5007) passes CALLER as the owner to that same write, with no signature. The precompile call at pc 6589 is the code's only recovery, and permit is the only jump to it (PUSH2 1970 at pc 1820).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for holders with real code: neither isValidSignature selector is in the code (no-1271-32, no-1271-bytes).
- Ruled out: A second signed function: one recovery site (STATICCALL to 0x01 at pc 6589), reached only from permit (PUSH2 1970 at pc 1820); attach, forge, sweep and the owner-only function at 0x4ee97a53 take no signature.
- Ruled out: A fixed gas amount: the precompile call passes GAS, not a constant (60015afa), so permit pays the higher price from the gas its sender provides.
- Ruled out: A pause or gate: the dispatcher has no pause function, and a permit call at the block is accepted (permit-probe).
- Ruled out: An unused address: not a proxy (EIP-1967 slots zero), the token has a supply (supply), it owns Uniswap V3 position 1383904, and the dossier counts one call in 90 days.
- Ruled out: A direct alternative: approve sets the caller's own allowance and returns true (approve-probe), so nothing is locked.
- Ruled out: Other copies: the study counts two addresses with this code; this card is about this address alone.
- Ruled out: A replay: the dossier lists no replay for this code family, so the card rests on bytecode and calls.
- Ruled out: A fault usable today in this path: the allowance is written for the holder named in the call, and the caller is not used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
