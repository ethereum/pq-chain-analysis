---
id: okxfootballcup-bd88cf9a-rotate-signer-before-migrating
format: 2
title: Football Cup NFT mint signers must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key moves to real code; minting is closed and the owner can replace the keys
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd88cf9a9e8c6c6e608536a1df9dcc3785ca6092'
  name: OKXFootballCup
  code: verified
  code_url: https://etherscan.io/address/0x180d4f99634d98181ce840f65a428ec7061c1ff7#code
  proxy_of: '0x180d4f99634d98181ce840f65a428ec7061c1ff7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x37b31c7239b6d7c38801bf32831c2bed66e7c1b6'
value:
  usd: 36
  basis: held
activity: {}
impact: liveness
action: Replace a signer key with setAppSignerAccount or setWebSignerAccount before that key's account moves to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x180d4f99634d98181ce840f65a428ec7061c1ff7'
  file: contracts/OKXFootballCup.sol
  line: 331
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: _verify recovers the signer of the mint hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x180d4f99634d98181ce840f65a428ec7061c1ff7'
  file: contracts/OKXFootballCup.sol
  lines:
  - 333
  - 336
  has: signer == _appSignerAccount || signer == _webSignerAccount
  says: the recovered signer must be the stored app or web signer key
  for:
  - evidence-1
  - justification
  - what
- id: oz
  source: '0x180d4f99634d98181ce840f65a428ec7061c1ff7'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile only
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x180d4f99634d98181ce840f65a428ec7061c1ff7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: appkey
  storage: '0xbd88cf9a9e8c6c6e608536a1df9dcc3785ca6092'
  slot: 418
  is: '0x7ad82a1469ad911e66e0d439abdf18f7037b1b14'
  says: the app signer key is set
  for:
  - what
- id: webkey
  storage: '0xbd88cf9a9e8c6c6e608536a1df9dcc3785ca6092'
  slot: 419
  is: '0xec5ad5d182fa21dee493e64520a9cf15d78890e1'
  says: the web signer key is set
  for:
  - what
- id: gate
  source: '0x180d4f99634d98181ce840f65a428ec7061c1ff7'
  file: contracts/OKXFootballCup.sol
  line: 144
  has: 'require(block.timestamp < mintEndTime, "FootballCup: mint stage ended");'
  says: every signed mint requires the block time to be before mintEndTime
  for:
  - evidence-2
  - what
- id: mintend
  call: '0xbd88cf9a9e8c6c6e608536a1df9dcc3785ca6092'
  fn: mintEndTime()(uint256)
  is: 1669200329
  says: the mint window ended on 2022-11-23
  for:
  - evidence-2
  - justification
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time is 2026-11-18, after the window
  for:
  - evidence-2
  - justification
  - what
- id: closed
  call: '0xbd88cf9a9e8c6c6e608536a1df9dcc3785ca6092'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xa733dbe7000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b0f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b75'
  reverts_with: 'FootballCup: mint stage ended'
  says: a mint call at the block reverts because the window ended
  for:
  - evidence-2
  - what
- id: reopened
  call: '0xbd88cf9a9e8c6c6e608536a1df9dcc3785ca6092'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xa733dbe7000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b0f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b75'
  override:
    '0xbd88cf9a9e8c6c6e608536a1df9dcc3785ca6092':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000192': '0x00000000000000000000000000000000000000000000000000000000ee6b2800'
        '0x00000000000000000000000000000000000000000000000000000000000001a2': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: 'with mintEndTime moved later and a test key as app signer, the same signed mint (amount 0) succeeds: no
    other guard closes it'
  for:
  - what
- id: setend
  source: '0x180d4f99634d98181ce840f65a428ec7061c1ff7'
  file: contracts/OKXFootballCup.sol
  lines:
  - 489
  - 491
  has: function setMintEndTime(uint256 _mintEndTime) public onlyOwner { mintEndTime = _mintEndTime; }
  says: the owner can set a new mint end time
  for:
  - evidence-2
  - what
- id: setapp
  source: '0x180d4f99634d98181ce840f65a428ec7061c1ff7'
  file: contracts/OKXFootballCup.sol
  lines:
  - 457
  - 459
  has: function setAppSignerAccount(address appSignerAccount) public onlyOwner { _appSignerAccount = appSignerAccount;
    }
  says: the owner can replace the app signer key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setweb
  source: '0x180d4f99634d98181ce840f65a428ec7061c1ff7'
  file: contracts/OKXFootballCup.sol
  lines:
  - 461
  - 463
  has: function setWebSignerAccount(address webSignerAccount) public onlyOwner { _webSignerAccount = webSignerAccount;
    }
  says: the owner can replace the web signer key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xbd88cf9a9e8c6c6e608536a1df9dcc3785ca6092'
  fn: owner()(address)
  is: '0x37b31c7239b6d7c38801bf32831c2bed66e7c1b6'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: ownernonce
  nonce: '0x37b31c7239b6d7c38801bf32831c2bed66e7c1b6'
  is: 5849
  says: 'the owner has sent 5,849 transactions: a live account'
  for:
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0x37b31c7239b6d7c38801bf32831c2bed66e7c1b6'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bd88cf9a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OKXFootballCup proxy 0xbd88cf9a (runs 0x180d4f99): mint accepts only an ECDSA signature from one
    of two stored signers (app slot 418, web slot 419), no ERC-1271. INFORMATIONAL PQ-17 migration notice. Dormant:
    the mint window closed 2022-11-23 (mintEndTime 1669200329); the live owner 0x37b3 (5,849 transactions) can reopen
    it with setMintEndTime and replace either key, backed by an override run (only moving the end time reverts on
    the signature; with a test signer too, the mint succeeds). Holds 0.0198 ETH, which no implementation function
    sends out (only an owner upgrade could). Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify (OKXFootballCup.sol:331-336) accepts only the stored app/web key via ecrecover; mint window ended (mintEndTime 1669200329), owner EOA can reopen and rotate keys, override run succeeds"
  claims: "c09ab66748b5f579fba78a254aa5b32b80b67727eba0fdc3127f6f59dd059c6d"
related: []
---

## What happens

Minting here needs an ECDSA signature from one of two stored signer keys, with no ERC-1271 check. Minting is dormant: its window closed in November 2022, and the owner, a live account, can reopen it and replace either key. A key moved to real code stops counting.

## Evidence

- [_verify](https://etherscan.io/address/0x180d4f99634d98181ce840f65a428ec7061c1ff7#code) recovers the signer with ECDSA and accepts only the app or the web signer key.
- The [mint window](https://etherscan.io/address/0xbd88cf9a9e8c6c6e608536a1df9dcc3785ca6092#readProxyContract) ended at 1669200329 (2022-11-23); the owner can set a new end with setMintEndTime.
- The [owner](https://etherscan.io/address/0x37b31c7239b6d7c38801bf32831c2bed66e7c1b6) can replace each key with setAppSignerAccount or setWebSignerAccount.

## Reviewer notes

### Mechanism

The proxy runs OKXFootballCup. mint, mintBatch and mintBatchWithETH each pass the stageOne modifier (mintStartTime set, block time between mintStartTime and mintEndTime), the token id range, then _verify: the hash is marked used, ECDSAUpgradeable.recover (plain ecrecover) gives the signer, which must equal _appSignerAccount (slot 418) or _webSignerAccount (slot 419); a per-caller cap of 3 (1 for the web key) follows, then the per-id pause windows and a deposit into the stake contract. The owner (onlyOwner) sets both keys and mintEndTime, and can upgrade (UUPS _authorizeUpgrade onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: mintEndTime is 1669200329 and the block time 1794969479, so the mint reverts with 'mint stage ended'; but setMintEndTime is onlyOwner and the owner is an EOA with 5,849 transactions. With mintEndTime and the app key overridden, a signed mint of amount 0 succeeds at the block, so the stake contract's deposit and the pause windows of id 1 do not close it.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector, and _verify calls only ECDSAUpgradeable.recover.
- Ruled out: another path doing the same act: no other function in the source calls _mint or _mintBatch; the owner has no mint of its own.
- Ruled out: keys unset or already code: both keys are set and have no code and nonce 0 at the block (signing-only keys, presumed live).
- Ruled out: something breaking with nobody migrating: recover forwards all gas to the precompile; no fixed gas amount.
- Ruled out: the implementation 0x180d4f99 itself: its row was settled removed; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
