---
id: signitopool-d44f1878-own-signature-only-exit
format: 2
title: AirSign escrows stay unclaimed if the voucher signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a voucher signer moves its account to real code; claiming the escrow first avoids
  it.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd44f1878626023f1b808cad6002ceac6e34f7a82'
  name: SignitoPool
  code: verified
  code_url: https://etherscan.io/address/0xd44f1878626023f1b808cad6002ceac6e34f7a82#code
  copies: 1
  upgradeable: 'no'
  admin: '0xacf5e26b170137a6002377bb9cb604805e47ba4c'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Tell AirSign users to claim their open escrows before their wallet accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xd44f1878626023f1b808cad6002ceac6e34f7a82'
  file: src/SignitoPool.sol
  lines:
  - 357
  - 358
  has: require(recovered == escrow.voucherSigner, "invalid signature");
  says: claimAirsign requires the recovered address to equal the escrow's stored voucher signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd44f1878626023f1b808cad6002ceac6e34f7a82'
  file: src/SignitoPool.sol
  line: 380
  has: address signer = ecrecover(hash, v, r, s);
  says: the voucher is recovered with ecrecover only
  for:
  - evidence-1
  - what
- id: store
  source: '0xd44f1878626023f1b808cad6002ceac6e34f7a82'
  file: src/SignitoPool.sol
  line: 330
  has: 'voucherSigner: voucherSigner,'
  says: mintAirsign stores the voucher signer in the escrow
  for:
  - action
  - justification
  - what
- id: typical
  source: '0xd44f1878626023f1b808cad6002ceac6e34f7a82'
  file: src/SignitoPool.sol
  line: 301
  has: Typically the user's MetaMask wallet address
  says: the voucher signer is typically the user's wallet
  for:
  - action
  - what
- id: claimgate
  source: '0xd44f1878626023f1b808cad6002ceac6e34f7a82'
  file: src/SignitoPool.sol
  line: 344
  has: ) external onlyRelayer {
  says: only the relayer calls claimAirsign
  for:
  - evidence-2
  - what
- id: release
  source: '0xd44f1878626023f1b808cad6002ceac6e34f7a82'
  file: src/SignitoPool.sol
  line: 362
  has: '(bool ok, ) = recipient.call{value: escrow.amount}("");'
  says: a valid voucher sends the escrowed ETH to the recipient
  for:
  - what
- id: pq
  source: '0xd44f1878626023f1b808cad6002ceac6e34f7a82'
  file: src/SignitoPool.sol
  lines:
  - 252
  - 263
  has: '(bool ok1, ) = recipient.call{value: recipientAmount}("");'
  says: processQueue, relayer only, sends pool ETH to any recipient without a signature
  for:
  - evidence-2
  - what
- id: relayer
  call: '0xd44f1878626023f1b808cad6002ceac6e34f7a82'
  fn: relayer()(address)
  is: '0xf70494e69ae7090db21179d2412d76566959b43c'
  says: the relayer at the block
  for:
  - evidence-2
- id: relayercode
  nonce: '0xf70494e69ae7090db21179d2412d76566959b43c'
  is: 33
  says: the relayer is a live account that has sent 33 transactions
  for:
  - evidence-2
- id: deposit
  source: '0xd44f1878626023f1b808cad6002ceac6e34f7a82'
  file: src/SignitoPool.sol
  line: 130
  has: state.deposited += msg.value;
  says: the pool's ETH comes from users' shield deposits
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd44f1878626023f1b808cad6002ceac6e34f7a82'
  is: '1000000000000000'
  says: the pool holds 0.001 ETH
  for:
  - whose
- id: pool
  call: '0xe6ca50a90329d2e9dc84c0d875d74793dfdb2511'
  fn: pool()(address)
  is: '0xd44f1878626023f1b808cad6002ceac6e34f7a82'
  says: the sETH token accepts mints and burns from this pool, so mintAirsign can run
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d44f1878, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: key-state / what-2: no AirSign escrow has ever been created here (no AirsignMinted log in the
    contract''s whole life), so none is open to lock; the card must say AirSign is unused and only future escrows
    are affected; direct-path / impact: the relayer can pay the escrowed ETH out through processQueue without any
    signature, so a migrating signer does not lock funds; impact funds-locked is wrong, at most the user depends
    on the relayer (the card was edited after this answer)'
- who: reader-51, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to PQ-16 (own-signature-only exit), INFORMATIONAL, as
    the author found, with a reader''s correction. The relayer is checked as msg.sender, never recovered, so the
    old claim was wrong; the signature that matters is the AirSign voucher: claimAirsign recovers it with ecrecover
    only (lines 368-383) and requires the voucherSigner stored in the escrow, which no function changes. The refuter
    objected that funds-locked is wrong because processQueue lets the relayer send pool ETH to anyone without a
    signature, and that no AirSign escrow has been created (its logs over the contract''s life show 7 Shielded events
    and no AirsignMinted). The reader agreed on the first: impact is now liveness and What happens says the relayer
    can still pay the escrow by hand. The second stays the card''s open question (whether any escrow exists at the
    block), so it stays a candidate. PQ-15 ruled out because the voucher signer can already sign a second voucher.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAirsign (SignitoPool.sol:340-366) recovers only via ecrecover (:380) against the escrow's stored voucherSigner (:330, :358); no ERC-1271 path; relayer and balance reads match the node"
  claims: "d4b45c8d49cd77ebc4f8dba32e6bb38f6908ba62aabc582841f5238e13a0ae3b"
related: []
---

## What happens

This pool pays an AirSign escrow when the relayer submits a voucher signed with ECDSA by the escrow's stored signer, typically the user's wallet. If that account takes real code, the voucher fails; the relayer can still pay the escrow by hand, and an EIP-7702 delegation keeps working.

## Evidence

- [claimAirsign](https://etherscan.io/address/0xd44f1878626023f1b808cad6002ceac6e34f7a82#code) recovers the voucher with ecrecover and requires the signer stored in the escrow.
- The [relayer](https://etherscan.io/address/0xf70494e69ae7090db21179d2412d76566959b43c) alone calls claimAirsign and processQueue; processQueue sends pool ETH to any recipient.

## Reviewer notes

### Mechanism

mintAirsign (onlyRelayer, lines 302-336) checks the vault's OTS preimage, burns sETH and stores an escrow whose voucherSigner the relayer passes in (line 330); the comment at line 301 says it is typically the user's MetaMask address. No function changes voucherSigner afterwards. claimAirsign (onlyRelayer, lines 340-366) hashes nonceHash, recipient and amount as an eth_personal_sign message, recovers it with ecrecover in _recoverSigner (lines 368-383) and requires the result to equal escrow.voucherSigner (line 358), then sends the amount to the recipient. Under EIP-8151 the recovery returns nothing once the voucher signer's account has real code, so the escrow can no longer be claimed. processQueue (onlyRelayer, lines 252-272) sends any amount of the pool's ETH to any recipient without a signature, so the relayer can still pay the user by hand. At the block the relayer is an EOA with nonce 33, the owner (who can replace the relayer with setRelayer) is an EOA with nonce 7, the sETH token's pool is this address, and the pool holds 0.001 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the earlier claim that the relayer key must be rotated: the relayer is checked as msg.sender (line 76), never recovered, so setRelayer is not a signature rotation.
- Ruled out: an ERC-1271 or code-size path for a voucher signer with code: _recoverSigner uses ecrecover only (lines 368-383).
- Ruled out: a voucher another party relies on (PQ-15): the voucher signer can sign a second voucher for the same escrow to any recipient, so the holder of the first voucher is never safe before the claim; migrating adds nothing to that.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin, which forwards all gas.

### Questions

- Does any AirSign escrow exist at block 26,438,999? Only AirsignMinted logs of this address show it; the three latest traced transactions call processQueue, burnAndQueue and batchAdminMint, not the AirSign functions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
