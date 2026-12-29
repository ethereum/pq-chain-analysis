---
id: inbeterc721redeemrouter-f58bdd0a-fixed-signer
format: 2
title: Redeem router's fixed signer stops counting if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the redemption and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  name: InbetERC721RedeemRouter
  code: verified
  code_url: https://etherscan.io/address/0xf58bdd0ae562494076dd700fcfb8e822455e4a95#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd0669b6a7992d623d8f5fd441138b699360007a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the redemption signer's account free of real code while redemption can reopen; an EIP-7702 delegation
  is fine.
evidence_level: source
checks:
- id: rec
  source: '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  file: InbetDG/InbetERC721RedeemRouter.sol
  line: 111
  has: return ecrecover(message, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  file: InbetDG/InbetERC721RedeemRouter.sol
  line: 101
  has: return (recoverSigner(message, signature) == verifyAddress);
  says: the recovered address must equal the stored verifyAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  file: InbetDG/InbetERC721RedeemRouter.sol
  line: 40
  has: verifyAddress = _verifyAddress;
  says: verifyAddress is set in the constructor, its only assignment in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  file: InbetDG/InbetERC721RedeemRouter.sol
  line: 59
  has: require(verify(msg.sender, _amount, _seed, signature), "invalid signature");
  says: redemption requires the signature check
  for:
  - what
- id: inactive
  source: '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  file: InbetDG/InbetERC721RedeemRouter.sol
  line: 51
  has: revert("inactive");
  says: the unsigned redeemBatch always reverts
  for:
  - what
- id: window
  source: '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  file: InbetDG/InbetERC721RedeemRouter.sol
  line: 55
  has: require(startTime < block.timestamp && block.timestamp < endTime, "burn inactive");
  says: redemption runs only before endTime
  for:
  - what
- id: update
  source: '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  file: InbetDG/InbetERC721RedeemRouter.sol
  lines:
  - 44
  - 48
  has: function update(uint _startTime, uint _endTime, uint _price) public onlyOwner {
  says: the owner can set a new start and end time
  for:
  - action
  - evidence-2
  - what
- id: endtime
  call: '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  fn: endTime()(uint256)
  is: 1686934800
  says: the redemption window ended at 1686934800, 2023-06-16
  for:
  - evidence-2
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is after endTime
  for:
  - evidence-2
  - what
- id: owner
  call: '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  fn: owner()(address)
  is: '0xdd0669b6a7992d623d8f5fd441138b699360007a'
  says: the owner that can call update
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0xdd0669b6a7992d623d8f5fd441138b699360007a'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: ownernonce
  nonce: '0xdd0669b6a7992d623d8f5fd441138b699360007a'
  is: 148
  says: the owner has sent 148 transactions, a live key
  for:
  - what
- id: signer
  call: '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  fn: verifyAddress()(address)
  is: '0x2b347850926bbeac92270d08771085e1a2f9af17'
  says: the stored signer
  for:
  - what
- id: signercode
  code: '0x2b347850926bbeac92270d08771085e1a2f9af17'
  is: empty
  says: the signer's account has no code at the block, so it can still sign
  for:
  - what
- id: burner
  call: '0x57c4d987431a4582a5e3ce9a3a9a5f1e9f55757c'
  fn: getBurnableAddress()(address)
  is: '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  says: the token lets this router burn
  for:
  - what
- id: minter
  call: '0x1ea6ba8c86dbaa16c5e6e085f8db6c1eb8eda3a6'
  fn: operators(address)(bool)
  args:
  - '0xf58bdd0ae562494076dd700fcfb8e822455e4a95'
  is: true
  says: the redeemed collection lets this router mint
  for:
  - what
- id: "who-sends"
  source: "0xf58bdd0ae562494076dd700fcfb8e822455e4a95"
  file: "InbetDG/InbetERC721RedeemRouter.sol"
  line: 59
  has: "require(verify(msg.sender, _amount, _seed, signature), \"invalid signature\");"
  says: "redeemBatchWithVerification acts for its sender: holders send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f58bdd0a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''What the team can do'' is empty, but an INFORMATIONAL notice must say what to do first;
    it should say e.g. ''Keep the redemption signer''s account free of real code (a 7702 delegation is fine) while
    redemption may reopen.'' (the card was edited after this answer)'
- who: reader-149, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: InbetERC721RedeemRouter: redemption accepts only an ECDSA signature recovering to verifyAddress,
    set in the constructor and written by no function, in a contract that is not upgradeable: moved to fixed-signer,
    PQ-17, INFORMATIONAL. Redemption closed at endTime (2023-06-16); the owner can reopen it with update. The signer
    is a separate account without code, not the owner as the old row said. Refuter objected only that the action
    was empty; resolved by the reader: action now says to keep the signer''s account free of real code while redemption
    can reopen (EIP-7702 delegation is fine).'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAddress is set only in the constructor (line 40) and compared via ecrecover (lines 101, 111); window dormant (endTime 1686934800), owner EOA can reopen via update"
  claims: "cc03b397e3ab2756521ee6fdda02b6a9ea1002b02d97fe598337ee56583b73e2"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares ecrecover to verifyAddress set only in constructor (lines 40, 101, 111), no setter; window closed 2023-06-16, owner can reopen via update; burn/minter permissions still set; signer no code; holders lose, unfixed third-party"
  claims: "ecd3d498b923f309c940195b1d49e28721469df7d2442db7e9d07fe5d9b03218"
related: []
---

## What happens

The router burns a token and mints its redeemed copy only with a signature from one key, set at deployment. Redemption closed on 2023-06-16; the owner can reopen it. If that key's account takes real code, redemption cannot run again. Holders cannot make it vouch; a 7702 delegation still works.

## Evidence

- [verify](https://etherscan.io/address/0xf58bdd0ae562494076dd700fcfb8e822455e4a95#code) recovers the signature with ecrecover and compares it with verifyAddress, set only in the constructor.
- [endTime](https://etherscan.io/address/0xf58bdd0ae562494076dd700fcfb8e822455e4a95#readContract) is 1686934800 (2023-06-16); the owner can move it with update.

## Reviewer notes

### Mechanism

redeemBatchWithVerification (lines 54-82) requires startTime < block.timestamp < endTime (line 55), an unused signature, and verify(msg.sender, _amount, _seed, signature) (line 59). verify (lines 92-102) hashes the caller, amount, seed and the router's address with the eth_sign prefix, recovers the signer with ecrecover (line 111) and compares it with verifyAddress (line 101). verifyAddress is written only in the constructor (line 40); no other function in the source assigns it, and the address is not a proxy (no upgrade path). For each token id the router then calls token.burn and mirrorToken.mint; at the block the token's burnable address is this router and the redeemed collection lists it as an operator, so both calls would still pass. redeemBatch, the unsigned path, always reverts with "inactive" (line 51). At the block endTime is 1686934800 (2023-06-16) and the block's timestamp is 1794969479, so the signed path is dormant; the owner, an account without code that has sent 148 transactions, can reopen it with update (lines 44-48). verifyAddress is 0x2b347850926bbeac92270d08771085e1a2f9af17, an account without code. Under EIP-8151 a signer account with real code recovers to nothing, verify fails, and only a new deployment (with the token's burnable address and the collection's operator moved to it) restores redemption. Amended text: holders need the key's signature and lose the redemption when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old row's stored signer that a function can replace: verifyAddress is assigned only in the constructor (line 40), the owner functions are update and withdraw, and the code is not upgradeable, so the root issue is fixed-signer, not rotate-signer-before-migrating.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verify and recoverSigner (lines 92-112) use ecrecover only.
- Ruled out: a direct path without a signature: redeemBatch always reverts (line 51).
- Ruled out: the path closed for good: endTime has passed, but the owner is an account without code that can call update, and the router still holds burn and mint rights on both collections.
- Ruled out: something that breaks with nobody migrating: the recovery uses Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: funds at stake here: value is 0 ETH and no priced tokens; price is 0 and fees are forwarded at once, and withdraw sends any balance to moneyReceiver.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
