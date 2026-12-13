---
id: hedera-530affaa-signed-shortcut-lost
format: 2
title: Hedera token holders lose signed permits once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval fails for a holder whose account takes real code; a direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x530affaad3263a16830f467a586be42dc19cb17b'
  name: Hedera
  code: verified
  code_url: https://etherscan.io/address/0x530affaad3263a16830f467a586be42dc19cb17b#code
  copies: 6
  family: aa13ea5b7322a864909488af29bcb68f
  upgradeable: 'no'
  admin: '0x4f2c49c54cf28549a222188fc9c5456092035fd7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Use a direct approve call from the account once it takes real code; permit stops working for that account.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x530affaad3263a16830f467a586be42dc19cb17b'
  file: Wrapped Hbar.sol
  line: 1429
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the permit path recovers the signature with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x530affaad3263a16830f467a586be42dc19cb17b'
  file: Wrapped Hbar.sol
  lines:
  - 1430
  - 1433
  has: if (signer != owner_)
  says: the permit approves the owner named in the call only when the recovery matches
  for:
  - evidence-1
  - what
- id: direct-approve
  source: '0x530affaad3263a16830f467a586be42dc19cb17b'
  file: Wrapped Hbar.sol
  lines:
  - 1118
  - 1120
  has: address owner_ = _msgSender(); _approve(owner_, spender, amount);
  says: approve sets the caller's own allowance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-erc1271
  bytecode: '0x530affaad3263a16830f467a586be42dc19cb17b'
  has: '0x1626ba7e'
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: permit-works
  call: '0x530affaad3263a16830f467a586be42dc19cb17b'
  data: '0xd505accf00000000000000000000000077c4ae08b227daeca3c5f29d2183739dc75e4889000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001b6f4bd3ab774ad8eb7ba762d233d309224a8c587e7f66db3db370a143affcea73369a2744370eeab26e0d2830f5a19e1ccaf4dd194ff793edec1515d7b48b4a6c'
  is: ''
  says: a permit signed by a fresh key with nonce 0, submitted from no address, succeeds
  for:
  - what
- id: permit-mismatch
  call: '0x530affaad3263a16830f467a586be42dc19cb17b'
  data: '0xd505accf00000000000000000000000077c4ae08b227daeca3c5f29d2183739dc75e4889000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001c6f4bd3ab774ad8eb7ba762d233d309224a8c587e7f66db3db370a143affcea73369a2744370eeab26e0d2830f5a19e1ccaf4dd194ff793edec1515d7b48b4a6c'
  reverts_with: '0x4b800e46'
  says: the same permit with the wrong v reverts at the owner comparison
  for:
  - what
- id: supply
  call: '0x530affaad3263a16830f467a586be42dc19cb17b'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000000000
  says: the token's total supply at the block
  for:
  - what
- id: owner-balance
  call: '0x530affaad3263a16830f467a586be42dc19cb17b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f2c49c54cf28549a222188fc9c5456092035fd7'
  is: 99900000000002000197776549362312
  says: the owner's balance; supply minus it is what other addresses hold
  for:
  - what
- id: owner-addr
  call: '0x530affaad3263a16830f467a586be42dc19cb17b'
  fn: owner()(address)
  is: '0x4f2c49c54cf28549a222188fc9c5456092035fd7'
  says: the address that owns the contract at the block
  for:
  - what
- id: name-onchain
  call: '0x530affaad3263a16830f467a586be42dc19cb17b'
  fn: name()(string)
  is: Hedera
  says: the token's name on chain is Hedera
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-530affaa, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: addresses other than the owner hold about 0.1% of the supply (supply 100000000000000000000000000000000,
    owner 0x4f2c...fd7 holds 99900000000002000197776549362312 = 99.9%, others 99999999997999802223450637688), not
    about 1%; the sentence should say about 0.1% (the card was edited after this answer)'
- who: reader-80, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hedera, a wrapped-HBAR token (verified source): permit recovers the signature with a plain ECDSA.recover
    whose only recovery call is ecrecover and reverts ERC2612InvalidSigner unless the recovered address equals the
    owner named in the call, with no ERC-1271 selector in the 7,432-byte code, while approve sets the caller''s
    own allowance with no signature - the PQ-19 shape, INFORMATIONAL (the row was LOW): a holder whose account takes
    real code loses the permit path while the direct approve keeps working; a delegation keeps recovers; nothing
    is locked. The distribution reads are check-backed: supply 1e32, the owner holding 99.9%, other addresses about
    0.1%. A fresh-key permit with nonce 0 succeeds at the block and the wrong-v call reverts at the owner comparison,
    proving the signed path is open and the comparison is the failure point. The on-chain name Hedera is stated
    over the scaffold''s placeholder with a name() check. The entropy-gated mint functions revert for any caller
    but the deployer. Refuter''s single objection resolved by the reader''s correction and re-submission; reader
    settled from the sheet.'
- who: "reader-80"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: permit (source lines 1429-1433 re-read) recovers the signature with a plain ECDSA.recover whose only recovery call is ecrecover, reverts ERC2612InvalidSigner unless the recovered address equals the owner named in the call, and then sets that owner's allowance, with no ERC-1271 selector in the 7,432-byte verified code, while approve (lines 1118-1120) sets the caller's own allowance with no signature - the PQ-19 shape: a holder whose account takes real code loses the permit path while the direct approve keeps working, and an EIP-7702 delegation still recovers. The executed probes prove the signed path is open today (a fresh-key permit with nonce 0 succeeds) and that the owner comparison is the failure point (the wrong-v call reverts at it). The distribution claim is check-backed and now correct: supply 1e32, the owner holding 9.99e31 (99.9%), other addresses about 1e29 units (about 0.1%), and the contract itself holds no ETH or tokens. The on-chain name Hedera is stated over the scaffold's placeholder with a name() check. INFORMATIONAL fits; nothing is locked. No other card covers this address."
  claims: "7d049e99a0e702814cad99ff0046261340761a45a4208d36bfe2a3bdcc363a4a"
related: []
---

## What happens

A holder approves a spender by a permit anyone submits, or by a direct approve call from the holder's account. A holder whose account takes real code loses the permit path; an EIP-7702 delegation keeps working. Addresses other than its owner hold about 0.1% of the supply.

## Evidence

- [permit](https://etherscan.io/address/0x530affaad3263a16830f467a586be42dc19cb17b#code) recovers the signature and approves only when it matches the owner named in the call.
- [approve](https://etherscan.io/address/0x530affaad3263a16830f467a586be42dc19cb17b#code) sets the caller's allowance by direct call, with no signature.

## Reviewer notes

### Mechanism

permit (lines 1393-1434) checks the deadline, hashes Permit(owner, spender, value, nonce, deadline) with the EIP-712 domain of ("Hedera", "1", this chain and address), and recovers the signer with ECDSA.recover, whose only recovery call is ecrecover (line 825). It reverts ERC2612InvalidSigner unless the recovered address equals the owner named in the call, and then sets that owner's allowance (line 1433). approve (lines 1118-1120) sets the caller's own allowance with no signature; both paths write through the same _approve, which rejects only a zero address or a blacklisted spender. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so the comparison fails and permit reverts for that holder; an account holding an EIP-7702 delegation still recovers. At block 26,438,999 a permit from a fresh key with nonce 0 succeeds, and the same call with the wrong v reverts at the owner comparison. The address runs its own verified code, is not a proxy, and no function changes the recovery; its owner holds 99.9% of the supply and other addresses hold about 0.1%, while the contract itself holds no ETH and no tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: An ERC-1271 path: the deployed code holds no isValidSignature selector, and the recovery library offers none.
- Ruled out: A second signed path: the code's only ecrecover call site is in the recovery library that permit alone uses.
- Ruled out: A closed path: a permit from a fresh key with nonce 0 succeeds at the block, so the signed shortcut is live.
- Ruled out: An unused implementation: the address runs its own verified 7,432-byte code, is not a proxy, and the study's data shows calls to it in the 90 days before the block.
- Ruled out: Copies: five more addresses run the same code (the study's family data); this card reads only this address's state.
- Ruled out: A voucher checked later: the permit is checked in the same call that sets the allowance, so nothing is stored for a later on-chain check.
- Ruled out: A narrower direct path: approve and permit write through the same _approve and its checks, so the direct call is not narrower than the signed one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
