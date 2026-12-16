---
id: mskwithdraw-12d1c439-rotate-signer-before-migrating
format: 2
title: MSK withdrawals stop if a verifier key moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a verifier key moves to real code; the owner can replace either key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  name: MSKWithdraw
  code: verified
  code_url: https://etherscan.io/address/0x12d1c439b8071ebfcf196927b1f61c008854fa0f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x34d540e50a4da79cce7138db8b66ea57cdf49391'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a verifier key with setVerifyAddress1 or setVerifyAddress2 before moving that key's account to real
  code.
evidence_level: source
checks:
- id: rec1
  source: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  file: contracts/MSKWithdraw.sol
  lines:
  - 59
  - 62
  has: recoverSigner(ethSignedMessageHash, signature1) == m_Verify1,
  says: the first signature must recover the stored verifier 1
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  file: contracts/MSKWithdraw.sol
  lines:
  - 64
  - 67
  has: recoverSigner(ethSignedMessageHash, signature2) == m_Verify2,
  says: the second signature must recover the stored verifier 2
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  file: contracts/MSKWithdraw.sol
  line: 130
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recoverSigner uses plain ecrecover with no other way to accept a signer
  for:
  - what
- id: pull
  source: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  file: contracts/MSKWithdraw.sol
  line: 76
  has: msk.transferFrom(m_Bank, _msgSender(), _amount);
  says: a valid withdrawal pulls MSK from the bank account to the caller
  for:
  - evidence-1
  - what
- id: set1
  source: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  file: contracts/MSKWithdraw.sol
  lines:
  - 161
  - 163
  has: m_Verify1 = _address;
  says: the owner can replace verifier 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set2
  source: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  file: contracts/MSKWithdraw.sol
  lines:
  - 169
  - 171
  has: m_Verify2 = _address;
  says: the owner can replace verifier 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  fn: owner()(address)
  is: '0x34d540e50a4da79cce7138db8b66ea57cdf49391'
  says: the owner that can replace the verifier keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x34d540e50a4da79cce7138db8b66ea57cdf49391'
  is: 1020
  says: the owner is an account that has sent 1,020 transactions, so it is live
  for:
  - justification
- id: enabled
  call: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  fn: getWithdrawEnabled()(bool)
  is: true
  says: withdrawals are switched on at the block
  for:
  - what
- id: v1
  call: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  fn: getVerfiyAddress1()(address)
  is: '0x7f5467fd11f4c7c7f143b03883cda5432545dc13'
  says: verifier 1 is set
  for:
  - what
- id: v2
  call: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  fn: getVerfiyAddress2()(address)
  is: '0x439923c102cae9435b79698ea4af005682060c92'
  says: verifier 2 is set
  for:
  - what
- id: v1code
  code: '0x7f5467fd11f4c7c7f143b03883cda5432545dc13'
  is: empty
  says: verifier 1 has no code at the block
  for:
  - justification
- id: v2code
  code: '0x439923c102cae9435b79698ea4af005682060c92'
  is: empty
  says: verifier 2 has no code at the block
  for:
  - justification
- id: bank
  call: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  fn: getBankAddress()(address)
  is: '0xa69e1e8f7afd56126452acdbce27374570a52d48'
  says: the account withdrawals pull MSK from
  for:
  - evidence-3
- id: bankbal
  call: '0x72d7b17bf63322a943d4a2873310a83dcdbc3c8d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa69e1e8f7afd56126452acdbce27374570a52d48'
  is: '22098390967303652783390171'
  says: the bank holds about 22.1 million MSK
  for:
  - evidence-3
- id: allow
  call: '0x72d7b17bf63322a943d4a2873310a83dcdbc3c8d'
  fn: allowance(address,address)(uint256)
  args:
  - '0xa69e1e8f7afd56126452acdbce27374570a52d48'
  - '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  is: '99844764004000000000000000000'
  says: the bank has approved this contract to pull its MSK
  for:
  - evidence-3
- id: life
  call: '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  fn: getSignatureLifeTime()(uint256)
  is: 300
  says: a signature is valid for 300 seconds
  for:
  - what
- id: selfbal
  call: '0x72d7b17bf63322a943d4a2873310a83dcdbc3c8d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x12d1c439b8071ebfcf196927b1f61c008854fa0f'
  is: 0
  says: the contract itself holds no MSK
  for:
  - evidence-3
- id: tokname
  call: '0x72d7b17bf63322a943d4a2873310a83dcdbc3c8d'
  fn: symbol()(string)
  is: MSK
  says: the token withdrawals pay out is MSK
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-12d1c439, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MSKWithdraw: withdrawals pay out from the bank account only when both stored verifier keys sign (plain
    ecrecover, no ERC-1271); the live owner (1,020 transactions) can replace either key. Migration notice, PQ-17,
    INFORMATIONAL (re-rated from the study''s LOW); the contract holds nothing itself, so whose stays empty. Refuter
    agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (MSKWithdraw.sol:48-76) requires ecrecover to match stored m_Verify1/2, live at block (enabled, keys set, bank allowance); owner EOA can rotate via setVerifyAddress1/2"
  claims: "9dae02f282171a59d9dff0d1c1e57fa131565362082f1fbd388e8ed709882413"
related: []
---

## What happens

Withdrawals are on: a user gets MSK tokens from a bank account when two stored verifier keys both sign with ECDSA. If either key's account moves to real code, withdrawals stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x12d1c439b8071ebfcf196927b1f61c008854fa0f#code) requires both signatures to recover the two stored verifier addresses, then pulls MSK from the bank.
- The [owner](https://etherscan.io/address/0x34d540e50a4da79cce7138db8b66ea57cdf49391) can replace each verifier with setVerifyAddress1 and setVerifyAddress2.
- The [bank account](https://etherscan.io/address/0xa69e1e8f7afd56126452acdbce27374570a52d48) holds about 22.1 million MSK and has approved this contract to pull it; the contract holds none.

## Reviewer notes

### Mechanism

withdraw (lines 42-79) requires m_WithdrawEnabled, hashes sender, amount, time and the sender's counter, applies the eth_sign prefix, and requires recoverSigner(signature1) == m_Verify1 and recoverSigner(signature2) == m_Verify2. recoverSigner calls ecrecover directly with all gas. It then requires the signature to be under m_SignatureLifeTime old (300 s at the block), bumps the counter and calls MSK transferFrom(m_Bank, sender, amount). At the block withdrawals are enabled, verifiers are 0x7f54...dc13 and 0x4399...0c92 (EOAs, nonce 0), the bank 0xa69e...2d48 holds 22,098,390.97 MSK and has approved this contract for 99,844,764,004 MSK. setVerifyAddress1/2 (onlyOwner) replace the keys; the owner is an EOA with nonce 1020. The contract holds no ETH and no MSK.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for verifiers with code: withdraw has none (lines 59-67).
- Ruled out: a fixed gas amount: recoverSigner uses the ecrecover builtin, which forwards all gas (line 130).
- Ruled out: a direct path without signatures: withdraw is the only function that moves MSK, and it always checks both signatures; the owner can only change settings.
- Ruled out: a signature another party holds for long: signatures expire after 300 seconds (getSignatureLifeTime), so a migrating signer voids nothing lasting.
- Ruled out: unused or unset: withdrawals enabled, both verifier keys set and nonzero, bank balance and allowance nonzero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
