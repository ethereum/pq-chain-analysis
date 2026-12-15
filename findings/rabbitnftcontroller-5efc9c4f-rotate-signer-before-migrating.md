---
id: rabbitnftcontroller-5efc9c4f-rotate-signer-before-migrating
format: 2
title: Signer key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures from a signer that takes real code stop matching; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  name: RabbitNFTController
  code: verified
  code_url: https://etherscan.io/address/0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x40efaf29632a0dc49e862ff902947dcb85be6979'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace signController with setSignController before moving the signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  file: RabbitNFTController.sol
  line: 703
  has: contract RabbitNFTController is Ownable, ILayerZeroReceiver {
  says: the contract is declared with this name
  for:
  - name
- id: guard
  source: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  file: RabbitNFTController.sol
  line: 748
  has: require(msg.sender == address(endpoint));
  says: lzReceive requires the endpoint as caller
  for:
  - what
- id: fnsrc
  source: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  file: RabbitNFTController.sol
  line: 742
  has: function lzReceive(
  says: lzReceive is declared here
  for:
  - what
- id: verify
  source: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  file: RabbitNFTController.sol
  line: 758
  has: verifySign(toAddress, tokenIds, amounts, _destination, srcContract, destContract, sign);
  says: lzReceive calls verifySign
  for:
  - what
- id: ecr
  source: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  file: RabbitNFTController.sol
  lines:
  - 788
  - 790
  has: signController ==
  says: verifySign compares signController with the result of ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  file: RabbitNFTController.sol
  line: 812
  has: function setSignController(address newController) external onlyOwner {
  says: setSignController is owner-only
  for:
  - action
  - justification
  - what
- id: setter2
  source: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  file: RabbitNFTController.sol
  line: 813
  has: signController = newController;
  says: it replaces signController
  for:
  - action
  - what
- id: endpoint
  call: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  fn: endpoint()(address)
  is: '0x66A71Dcef29A0fFBDBE3c6a460a3B5BC225Cd675'
  says: the endpoint address at the block
  for:
  - what
- id: owner
  call: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  fn: owner()(address)
  is: '0x40EfAf29632a0dc49E862FF902947Dcb85Be6979'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  fn: signController()(address)
  is: '0x7c25f9B57307eFa1D2Cd6083b337A958d519Cc89'
  says: the signer at the block
  for:
  - what
- id: scode
  code: '0x7c25f9b57307efa1d2cd6083b337a958d519cc89'
  is: empty
  says: the signer has no code
  for:
  - what
- id: snonce
  nonce: '0x7c25f9b57307efa1d2cd6083b337a958d519cc89'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: omod
  source: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  file: RabbitNFTController.sol
  line: 647
  has: _checkOwner();
  says: onlyOwner runs _checkOwner
  for:
  - action
  - justification
  - what
- id: ocheck
  source: '0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c'
  file: RabbitNFTController.sol
  line: 662
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: _checkOwner requires the caller to be the owner
  for:
  - action
  - justification
  - what
- id: ocode
  code: '0x40efaf29632a0dc49e862ff902947dcb85be6979'
  is: empty
  says: the owner has no code
  for:
  - action
  - what
- id: ononce
  nonce: '0x40efaf29632a0dc49e862ff902947dcb85be6979'
  is: 73
  says: the owner's transaction count is 73
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5efc9c4f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''owner-only'' needs the onlyOwner body checked (Ownable line 646); action: card should
    state the owner is a code-less account with nonce 73 (a check), since the action depends on it; Questions: whether
    destContract NFTs let this controller mint is not stated (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate: the signController reads an account with no code and the owner-only
    setSignController replaces it; the refuter objected only to wording (the owner guard body and the owner''s code
    and nonce), which the author fixed with checks; whether the NFT contracts accept this controller as minter is
    under Questions.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is read: lzReceive endpoint guard (748), verifySign signController==ecrecover (788-790), onlyOwner setSignController (812-813, 647, 662), signer/owner no code, nonces 0 and 73."
  claims: "27c719556e39ac225522061163dbe8d3b681d1ef0a6b6257023e33730b697059"
related: []
---

## What happens

lzReceive accepts a message only from the endpoint, then verifySign compares the ecrecover result with signController. signController reads an account with no code and no sent transactions; setSignController, which needs the owner as caller, replaces it. The owner has no code, nonce 73.

## Evidence

- [verifySign](https://etherscan.io/address/0x5efc9c4f6dde7f8be71d3bcfe8439333ba845c4c#code) compares signController with the ecrecover result.

## Reviewer notes

### Mechanism

guard: lzReceive requires the endpoint as caller. ecr: verifySign compares signController with ecrecover. setter: setSignController is onlyOwner; owner reads the owner address. signer, scode, snonce: the signer read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: name: the contract line of the source. endpoint: the endpoint read at the block.

### Questions

- Do the NFT contracts a signed message names as destContract accept this controller as minter? Not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
