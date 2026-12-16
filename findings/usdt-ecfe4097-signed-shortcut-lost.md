---
id: usdt-ecfe4097-signed-shortcut-lost
format: 2
title: Holders of the USDT-named token lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  name: USDT
  code: verified
  code_url: https://etherscan.io/address/0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell the token's holders that permit stops working once their account takes real code; a direct approve
  call still works.
evidence_level: source
checks:
- id: code-here
  code: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  is: contract
  bytes: 7110
  says: the address runs the 7,110-byte contract the verified source describes
  for:
  - notes
- id: recover
  source: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  file: ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit hash with ECDSA
  for:
  - evidence-1
  - what
- id: owner-match
  source: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  file: ERC20Permit.sol
  lines:
  - 60
  - 62
  has: if (signer != owner)
  says: permit reverts unless the recovered address equals the holder named as owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  file: ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  has: 20c13b0b
  absent: true
  says: 'no legacy isValidSignature selector either: the code never asks a holder''s account'
  for:
  - what
- id: supply
  call: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is one billion tokens, exactly what the creation transaction minted
  for:
  - what
- id: bal-deployer
  call: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9de02982a6ef1720964b0fcba666a6d986123612'
  is: '999894981540000000000000000'
  says: the address the creation transaction funded holds 999,894,981.54 of the tokens
  for:
  - what
- id: bal-second
  call: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf27acf2918619a137046316a04d0140ab9fd03f5'
  is: '105018460000000000000000'
  says: the second address holds the other 105,018.46 tokens
  for:
  - what
- id: nonce-deployer
  call: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  fn: nonces(address)(uint256)
  args:
  - '0x9de02982a6ef1720964b0fcba666a6d986123612'
  is: 0
  says: 'the permit nonce of the funded address is 0: no permit call has ever named it as owner'
  for:
  - what
- id: nonce-second
  call: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  fn: nonces(address)(uint256)
  args:
  - '0xf27acf2918619a137046316a04d0140ab9fd03f5'
  is: 0
  says: the second address's permit nonce is 0 for the same reason
  for:
  - what
- id: not-paused
  call: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
- id: mint
  logs: '0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000009de02982a6ef1720964b0fcba666a6d986123612'
  from: 23824534
  to: 23824534
  count: 1
  has: 033b2e3c9fd0803ce8000000
  says: the creation transaction's single mint log issues the whole billion-token supply to one address
  for:
  - evidence-3
- id: deploy-tx
  tx: '0x15bde2d4ce9133d8af9959340dc5cc6cda4f5cd8c209c992076af62bcb01a55a'
  ok: true
  says: the creation transaction succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xecfe4097, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''neither has ever signed a permit'' claims more than its checks can show - nonces()==0
    for both addresses proves no permit call has ever named either as owner on chain, but a permit signed off-chain
    and never submitted (or reverted at the deadline check, before the nonce is consumed) leaves both nonces at
    0; the card should say what the checks prove, e.g. ''no permit has ever been used for either address'' or ''no
    permit call has ever named either address'' (the card was edited after this answer)'
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An OZ ERC-20-permit token named USDT (not Tether''s): permit recovers with the precompile and
    full gas with no ERC-1271 branch and nothing paused or upgradeable, so a holder whose account takes real code
    loses the signed permit path while a direct approve keeps working; an EIP-7702 delegation still recovers. PQ-19
    (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice. The token is essentially unused:
    one creation transaction minted the whole billion supply to a single address, two same-day transfers sent a
    105,018.46-token share to a second address, those two hold everything at the block, and both permit nonces read
    0 - no permit call has ever named either as owner, so the notice reaches nobody today. No team is named in code
    and the deployer is an unnamed EOA, so the action addresses the token''s holders and project stays unset. The
    refuter''s one objection was resolved as a reader correction: what-3''s ''neither has ever signed a permit''
    overreached its checks (nonces read only submitted permits, whose calls consume the named owner''s nonce even
    when the signature fails) and is reworded to ''no permit call has ever named either as owner'', which the nonces()
    checks back exactly; the refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All displayed claims match the verified OZ 5.5 source and node results: permit recovers with ecrecover and requires signer==owner, approve remains, no ERC-1271, no duplicate filed."
  claims: "6f0783a2025f1da90f98b52cdaa999a9f0f51a36f216b342a23c3645fc5b932c"
related: []
---

## What happens

This token lets a holder set an allowance with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its supply sits with two addresses; no permit call has ever named either as owner.

## Evidence

- [permit](https://etherscan.io/address/0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xecfe4097cccc6d6e2b4845c5d3fe1cd920af57fd#code) sets the caller's own allowance without a signature.
- The [creation transaction](https://etherscan.io/tx/0x15bde2d4ce9133d8af9959340dc5cc6cda4f5cd8c209c992076af62bcb01a55a) minted the whole supply to one address.

## Reviewer notes

### Mechanism

permit (lines 46-65 of the permit extension in the verified source) hashes the typed permit message with the stored domain separator, consumes the named owner's nonce, and recovers the signer with Solidity's ecrecover, which calls the precompile with all its gas. It reverts unless the recovered address equals the owner named in the call, then sets that owner's allowance; it never asks the owner's account. Under the studied change, an owner whose account holds real code recovers nothing, so every permit naming that owner reverts; an EIP-7702 delegation still recovers. approve (lines 120-124 of the token core) sets the caller's own allowance with no signature. One creation transaction minted the whole supply to a single address; two transfers the same day sent a 105,018.46-token share to a second address. At the pinned block those two hold the whole supply, and both permit nonces are 0: no permit call has ever named either as owner, because every permit call consumes its named owner's nonce even when the signature fails.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: the runtime code holds neither the final nor the legacy isValidSignature selector, and permit only compares the recovered address with the owner.
- Ruled out: a failure under the change with nobody migrating: the recovery is Solidity's ecrecover, which forwards all its gas, so the higher price alone does not fail it, and the study's record holds no replay of this contract.
- Ruled out: a closed path: the token is not paused, and permit has no gate beyond the deadline and the nonce.
- Ruled out: another recovery site: the verified source's only call to the precompile is the recovery inside permit; the transfer-and-call extensions check no signature.
- Ruled out: other holders of the supply: the two balances sum to the total supply, which is exactly the minted amount, so no third address holds tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
