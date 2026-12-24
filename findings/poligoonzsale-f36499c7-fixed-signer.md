---
id: poligoonzsale-f36499c7-fixed-signer
format: 2
title: Poligoonz sale stops admitting new buyers if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5'
  name: PoligoonzSale
  code: verified
  code_url: https://etherscan.io/address/0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26c3b144f5c2369eb8cb78579925eb9c701dce0f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code while this sale can still mint, or move the sale to a new contract
  with a new key first.
evidence_level: source
checks:
- id: buy-verify
  source: '0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5'
  file: PoligoonzSale.sol
  lines:
  - 331
  - 333
  has: require(verify(_startTime, _endTime, _maxPerWallet, _signature), "invalid signature");
  says: a first-time buyer must pass verify
  for:
  - what
- id: recover
  source: '0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5'
  file: PoligoonzSale.sol
  lines:
  - 369
  - 382
  has: return (recoverSigner(message, _signature) == verifyAddress);
  says: verify accepts only a signature whose ecrecover result equals verifyAddress
  for:
  - evidence-1
  - justification
  - what
- id: signer-set
  source: '0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5'
  file: PoligoonzSale.sol
  line: 307
  has: address public verifyAddress = 0x26C3b144F5c2369eB8Cb78579925EB9c701dCE0f;
  says: verifyAddress is set at deployment; the source has no function that writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: price
  source: '0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5'
  file: PoligoonzSale.sol
  line: 304
  has: uint public constant SALE_PRICE = 0.1 ether;
  says: each NFT costs 0.1 ETH
  for:
  - what
- id: proceeds
  source: '0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5'
  file: PoligoonzSale.sol
  lines:
  - 347
  - 348
  has: '(bool sent, ) = receiver.call{value: address(this).balance}("");'
  says: each sale mints the NFTs and sends the proceeds to the operator's receiver
  for:
  - whose
- id: signer-now
  call: '0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5'
  fn: verifyAddress()(address)
  is: '0x26c3b144f5c2369eb8cb78579925eb9c701dce0f'
  says: the signer key at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5'
  fn: owner()(address)
  is: '0x26c3b144f5c2369eb8cb78579925eb9c701dce0f'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
- id: signer-eoa
  code: '0x26c3b144f5c2369eb8cb78579925eb9c701dce0f'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: operator
  call: '0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9'
  fn: operators(address)(bool)
  args:
  - '0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5'
  is: true
  says: the NFT still lets this sale mint
  for:
  - what
- id: minted
  call: '0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9'
  fn: currentTokenId()(uint256)
  is: 645
  says: 645 tokens are minted
  for:
  - what
- id: cap
  call: '0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9'
  fn: lastTokenId()(uint256)
  is: 1000
  says: the NFT's cap is 1,000
  for:
  - what
- id: operator-set
  source: '0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9'
  file: PoligoonzNft.sol
  lines:
  - 1622
  - 1623
  has: operators[_operatorAddress] = _status;
  says: the NFT's owner can add a new sale contract as an operator
  for:
  - action
- id: receiver
  call: '0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5'
  fn: receiver()(address)
  is: '0xd3db8094b50f2f094d164c1131bb9e604dfe0590'
  says: the sale sends its proceeds to this receiver
  for:
  - notes
- id: receiver-clone
  bytecode: '0xd3db8094b50f2f094d164c1131bb9e604dfe0590'
  has: 73aa1c1b3bbbb59930a4e88f87345b8c513cc56fa65af4
  says: the receiver is a minimal proxy of 0xaa1c1b3b
  for:
  - notes
- id: receiver-receive
  bytecode: '0xaa1c1b3bbbb59930a4e88f87345b8c513cc56fa6'
  has: 5b36610129573415
  says: the receiver's code takes a call with no calldata and checks only whether ETH came with it (no revert on
    plain ETH)
  for:
  - notes
- id: who-sends
  source: '0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5'
  file: 'PoligoonzSale.sol'
  line: 370
  has: 'bytes32 message = prefixed(keccak256(abi.encodePacked(msg.sender, _startTime, _endTime, _maxPerWallet, address(this))));'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: r-f36499c7, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/action: the sale shows no use (0 transactions in 90 days) yet the card says ''while the
    sale runs''; it should state the sale is dormant and that the signer can restart it by signing new buyer windows;
    path-closed (open): buy needs the receiver, a 45-byte EIP-1167 clone with an unread implementation, to accept
    ETH; if it does not, the signed path is already closed and the card is wrong (the card was edited after this
    answer)'
- who: reader-149, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PoligoonzSale: a first-time buyer needs an ECDSA signature recovering to verifyAddress, set at deployment
    and written by no function, in a contract that is not a proxy: moved to fixed-signer, PQ-17, INFORMATIONAL.
    The signer is the owner, an account without code; the sale is still an operator of the NFT with 645 of 1,000
    minted. Refuter disagreed on two points, resolved by the reader: (1) the card spoke as if the sale were running;
    What happens now says it had no call in 90 days and the action says while this sale can still mint; (2) whether
    the proceeds receiver refuses plain ETH (which would close every purchase): read at the block, the receiver
    is a minimal proxy of 0xaa1c1b3b whose code handles an empty call with value by logging and stopping; three
    checks added (receiver, receiver-clone, receiver-receive).'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (PoligoonzSale.sol:369-382) requires ecrecover == verifyAddress, fixed at line 307 with no setter; sale is NFT operator and 645 < 1000 cap, so the path is live"
  claims: "57bcab49bb25a7fa9c683090588e21595b7945a4edcb88f141c3ba16bf75cec6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "9c5e57fda9d23e0334bad9883c628d76784e376a4b89bee00642087864ebb86c"
related: []
---

## What happens

This sale mints NFTs at 0.1 ETH each; a first-time buyer needs an ECDSA signature from one key, which no function can replace. Idle for 90 days, it is still an NFT operator, 645 of 1,000 minted. If the signer's account takes real code, new buyers are refused. Minters can't make the key vouch.

## Evidence

- [verify](https://etherscan.io/address/0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5#code) requires the recovered address to equal verifyAddress, set once at deployment.
- [verifyAddress](https://etherscan.io/address/0xf36499c787d4886e8c57bf232378fdb1b4b8d7d5#readContract) is the same account as the owner, with no code at the block.

## Reviewer notes

### Mechanism

buy (lines 331-350): when the caller has bought nothing yet, verify must pass; it stores the signed start time, end time and per-wallet cap for the caller, then checks the window, the cap and 0.1 ETH per token, calls the NFT's mintBatch and sends the whole balance to receiver. verify (lines 369-372) hashes the caller, the three values and this address with the eth_sign prefix, and requires that ecrecover (line 381) returns verifyAddress. verifyAddress is initialised at line 307 and no function writes it: the contract's only functions besides buy are setMaxPerWallet (line 352, writes a buyer's cap only), cashOut (line 360), and Ownable's renounceOwnership and transferOwnership. The contract is not a proxy. At the block, verifyAddress and owner() are both 0x26c3b144f5c2369eb8cb78579925eb9c701dce0f, an account with no code and nonce 11. The NFT 0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9 lists this sale as an operator, and currentTokenId 645 is below lastTokenId 1000, so the signed path can still mint. The NFT's owner (0x1b48a13bf76ece0fcd70aa24aab865972be23431, another account) can add another operator with updateOperator, which is the way to a new sale with a new key. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size branch: verify compares the ecrecover result only (lines 369-382).
- Ruled out: a setter for verifyAddress: none in the verified source; setMaxPerWallet writes only maxPerWallet, and an owner-set cap alone leaves startTime and endTime at zero, so the sale stays closed to that buyer (line 342).
- Ruled out: a closed path: the sale is still an NFT operator and the NFT cap (1,000) is not reached (645 minted); the sale windows are signed per buyer, so no stored window ends it.
- Ruled out: a buyer who already bought keeps buying within its signed window and cap without a new signature (line 332); only first-time buyers need the key.
- Ruled out: the dossier lists no copies, no recoveries on record and no call in the 90 days to the block; when the sale was last used is not read here.
- Ruled out: a receiver that refuses plain ETH, which would close every purchase: the receiver is a minimal proxy of 0xaa1c1b3b, whose code handles an empty call with value by logging it and stopping (its dispatch at offset 0xe1).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
