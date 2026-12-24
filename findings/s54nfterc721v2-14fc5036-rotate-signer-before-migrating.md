---
id: s54nfterc721v2-14fc5036-rotate-signer-before-migrating
format: 2
title: s54nftERC721v2 buys stop for a moderator whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the signed purchase or mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00'
  name: s54nftERC721v2
  code: verified
  code_url: https://etherscan.io/address/0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00#code
  copies: 2
  family: 4f7714f2ce02b995f8574a070e1e13b7
  upgradeable: 'no'
  admin: '0x716683d3906e8673a98ce560e07312f69a7046a5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the moderator's account without code; no function replaces it, so a new deployment is the only other
  fix.
evidence_level: source
checks:
- id: code-here
  code: '0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00'
  is: contract
  bytes: 12627
  says: the address runs its own 12,627 bytes of NFT code
  for:
  - notes
- id: buy-body
  source: '0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00'
  file: 54nft_erc721_v2.sol
  line: 198
  has: function buy(
  says: buy is defined here
  for:
  - what
- id: verify-call
  source: '0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00'
  file: 54nft_erc721_v2.sol
  line: 214
  has: require(verifyBuy(moderator, from, tokenid, reciver, payToken, payAmount, nonce, data), "Not allowed");
  says: the buy requires a signature by the moderator
  for:
  - evidence-1
  - what
- id: compare
  source: '0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00'
  file: verifySignature.sol
  line: 104
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered signer must equal the moderator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover-lib
  source: '0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00'
  file: verifySignature.sol
  line: 129
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00'
  file: 54nft_erc721_v2.sol
  line: 33
  has: moderator           = setModerator;
  says: the moderator is set once, in the constructor
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: cap
  call: '0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00'
  fn: maxSupply()(uint256)
  is: '420'
  says: the supply cap is 420
  for:
  - what
- id: who-sends
  source: '0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00'
  file: '54nft_erc721_v2.sol'
  line: 212
  has: 'if(msg.sender != moderator){'
  says: 'everyone but the moderator has to bring the signature'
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
reviews:
- who: r-14fc5036, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: mints have already stopped for everyone (supply = maxSupply = 420 at the block, and no
    function raises the cap), so a moderator taking real code cannot stop mints; the title should say that buys
    stop.; what-1: the contract does not let anyone mint, because mintToken reverts ''Max supply reached'' for every
    caller; it should say anyone can buy with a moderator-signed message and that minting ended at the 420 cap.;
    evidence-1 and evidence-2: both cite the dead mint path (mintToken line 167, v (the card was edited after this
    answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: s54nftERC721v2: buy (54nft_erc721_v2.sol line 198) calls verifyBuy (line 214) for a caller who is
    neither the moderator nor the creator; verifyBuy requires recoverSigner(...) == the moderator (verifySignature.sol
    line 104) with ecrecover at line 129, and the moderator is written only in the constructor (line 33). PQ-17,
    INFORMATIONAL: a moderator whose account takes real code cannot sign buys, and no function replaces it. Minting
    ended at the 420 cap (supply 420 of maxSupply 420), so the card is about buys. The refuter''s objections were
    that the card was written around the dead mint path; fixed.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "c5e9378f2ffa37d4cd61f190e51989b603ee87649921745289dd43b4196c9ec5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers need the key's signature and lose the signed purchase or mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "d9073d96a90c6344d9f6d71504ee6d91c49c7f40ff3e321261dd2c11e959c309"
related: []
---

## What happens

s54nftERC721v2 lets anyone buy a token with a message signed by its moderator; minting ended at the 420 cap. The signature is recovered with ecrecover and must equal the moderator. A moderator whose account takes real code cannot sign; no function replaces it. Buyers can't make the key vouch.

## Evidence

- [buy](https://etherscan.io/address/0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00#code) requires a moderator signature that recovers with ecrecover.
- [verifyBuy](https://etherscan.io/address/0x14fc5036be2388e2c2ab8a80c86755ef1fcf6e00#code) compares the recovered signer with the moderator named in the call.

## Reviewer notes

### Mechanism

buy (54nft_erc721_v2.sol line 198) calls verifyBuy (line 214) for a caller who is neither the moderator nor the creator; verifyBuy builds an Ethereum-signed message and requires recoverSigner(...) == the moderator (verifySignature.sol line 104), with ecrecover at line 129. The moderator is written once in the constructor (54nft_erc721_v2.sol line 33) and no function writes it. Minting ended at the cap: supply is 420 of maxSupply 420 at this block. Under the amended EIP-8151 only the key's own code could vouch for its signature. Buyers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas; the scan records no constant gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is with the moderator, which is the signed path this card is about.
- Ruled out: A signature another party holds and the contract checks later: the mint spends the signature in the same call, and a nonce is logged to stop reuse.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: A replaceable moderator: the source writes moderator only in the constructor (line 33); no function assigns it.
- Ruled out: A live mint path: mintToken reverts Max supply reached (supply 420 of maxSupply 420), so the card is about buy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
