---
id: biteyeexchange-39fbd114-rotate-signer-before-migrating
format: 2
title: BitEyeExchange withdrawals stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer key moves to real code; the owner can then add a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  name: BitEyeExchange
  label: BitEye 1
  code: verified
  code_url: https://etherscan.io/address/0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7#code
  copies: 3
  family: 5baafa54a5d224e943fc47d84a4a6033
  upgradeable: 'no'
  admin: '0xbbbce6a05d4fb741e435583217e06393518d8083'
value:
  usd: 2205
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner before moving any signer key's account to real code.
evidence_level: source
checks:
- id: withdraw
  source: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  file: BitEyeExchange.sol
  lines:
  - 129
  - 133
  has: require(isValidSignature(_signer, hash, v, r, s));
  says: withdraw requires a listed signer and that signer's signature over the user, token, amount and nonce
  for:
  - evidence-1
  - justification
  - what
- id: isvalid
  source: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  file: BitEyeExchange.sol
  lines:
  - 335
  - 340
  has: return signer == ecrecover(
  says: isValidSignature compares the signer with the ECDSA-recovered address only
  for:
  - evidence-1
  - justification
  - what
- id: addsigner
  source: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  file: BitEyeExchange.sol
  lines:
  - 79
  - 81
  has: function addSigner(address _signer) public onlyOwner {
  says: the owner can list a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removesigner
  source: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  file: BitEyeExchange.sol
  lines:
  - 83
  - 85
  has: function removeSigner(address _signer) public onlyOwner {
  says: the owner can delist a signer
  for:
  - what
- id: deposit
  source: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  file: BitEyeExchange.sol
  lines:
  - 124
  - 125
  has: balances[address(0)][msg.sender] = safeAdd(balances[address(0)][msg.sender], msg.value);
  says: deposits are credited to the depositing user's balance
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  is: '1221903760000000000'
  says: the exchange holds 1.22 ETH at the block
  for:
  - whose
- id: owner
  call: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  fn: owner()(address)
  is: '0xbbbce6a05d4fb741e435583217e06393518d8083'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xbbbce6a05d4fb741e435583217e06393518d8083'
  is: empty
  says: the owner is a key account without code
  for:
  - action
  - evidence-2
  - what
- id: ownernonce
  nonce: '0xbbbce6a05d4fb741e435583217e06393518d8083'
  is: 173
  says: the owner key has sent 173 transactions
  for:
  - action
  - evidence-2
- id: tx
  tx: '0x2fb13e5260b500dc1f28fd5e221e48a6882125bbd47b800aa68db26485f75bb3'
  to: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  ok: true
  says: a trade co-signed by 0xa02689b0...9d88 as the exchange signer succeeded
  for:
  - evidence-3
- id: signerset
  call: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  fn: signers(address)(bool)
  args:
  - '0xa02689b025127661b3a6866fd108e6c76d199d88'
  is: 'true'
  says: that signer is still listed at the block
  for:
  - evidence-3
- id: signercode
  code: '0xa02689b025127661b3a6866fd108e6c76d199d88'
  is: empty
  says: that signer has no code at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-39fbd114, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitEyeExchange: withdrawals need an ECDSA approval from a listed exchange signer, with no ERC-1271
    path; the owner (live EOA) can add a new signer with addSigner. INFORMATIONAL PQ-17 notice. Traders'' own order
    signatures are this address''s separate entry-by-own-signature-only card. Refuter agreed.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (BitEyeExchange.sol:129-133) requires a listed signer's bare-ecrecover signature; addSigner is onlyOwner; owner and signer 0xa026 (addrs[4] of the cited trade's input) have no code"
  claims: "cf08faec9796687ea2576be81ff5ab1c9f34216008ee11397384ac647b3fec31"
related: []
---

## What happens

The exchange pays out a user's deposit only when a listed signer signs the withdrawal with ECDSA; the owner adds and removes signers. A signer whose account moves to real code stops counting until the owner adds a new key; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7#code) requires a listed signer's ECDSA signature over the user, token, amount and nonce before it pays.
- [addSigner](https://etherscan.io/address/0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7#code) lets the owner, a key account without code, list a new signer.
- [A signer](https://etherscan.io/tx/0x2fb13e5260b500dc1f28fd5e221e48a6882125bbd47b800aa68db26485f75bb3) that co-signed a trade here is still listed and has no code.

## Reviewer notes

### Mechanism

withdraw (lines 129-144) takes the user as msg.sender, requires signers[_signer] and that isValidSignature(_signer, hash, v, r, s) holds for keccak256(this, msg.sender, token, amount, nonce); isValidSignature (lines 325-341) compares the signer with ecrecover of the prefixed hash and has no ERC-1271 branch. withdraw is the only function that sends a user's deposit out. addSigner and removeSigner (lines 79-85) are onlyOwner and set the signers mapping. The owner at the block is 0xbbbce6a0...8083, an account without code and with nonce 173; onlyOwner compares msg.sender, so the owner keeps calling addSigner even after moving its own account to code. trade (line 231) also needs the listed signer's ECDSA signature over the matched trade.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a direct path for users: withdraw always needs a listed signer's signature; no function sends a user's balance out without one (lines 118-323).
- Ruled out: an ERC-1271 path: isValidSignature only compares ecrecover's result (lines 335-340).
- Ruled out: a paused or closed path: paused() is false at the block and withdraw has no pause modifier.
- Ruled out: the users' own order signatures in trade and cancel (lines 227-228, 319) are a separate issue, the signed shortcut a user loses by moving to real code, handled in its own row.
- Ruled out: a signer key unset: 0xa02689b0...9d88, which signed the 2018 trade, is still listed and has no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
