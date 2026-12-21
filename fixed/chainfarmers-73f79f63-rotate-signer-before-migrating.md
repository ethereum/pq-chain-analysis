---
id: chainfarmers-73f79f63-rotate-signer-before-migrating
format: 2
title: ChainFarmers presale stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can set a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  name: ChainFarmers
  code: verified
  code_url: https://etherscan.io/address/0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b#code
  copies: 2
  family: f8a8db7e325f9f10d6083ce88863081b
  upgradeable: 'no'
  admin: '0x243aedea472a851a8e530303283cfb3db200e9e3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new presale signer with setPresaleSignerAddress before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  file: ChainFarmers.sol
  line: 509
  has: _messageHash.toEthSignedMessageHash().recover(_signature);
  says: the presale signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  file: ChainFarmers.sol
  line: 508
  has: presaleSignerAddress ==
  says: the recovered address is compared with the stored presale signer
  for:
  - evidence-1
  - justification
  - what
- id: required
  source: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  file: ChainFarmers.sol
  lines:
  - 558
  - 561
  has: verifySignerAddress(_messageHash, _signature)
  says: presaleMint requires the signer check to pass
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile
  for:
  - what
- id: no1271
  selector: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setter
  source: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  file: ChainFarmers.sol
  lines:
  - 389
  - 395
  has: presaleSignerAddress = _presaleSignerAddress;
  says: setPresaleSignerAddress replaces the presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  file: ChainFarmers.sol
  line: 391
  has: onlyOwner
  says: only the owner can replace the presale signer
  for:
  - action
  - evidence-2
  - what
- id: signer
  storage: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  slot: '0x9'
  is: '0x00000000000000000000000090926b8ccb6dd565950f2955f81921725b3a394f'
  says: the stored presale signer at the block
  for:
  - evidence-1
- id: signercode
  code: '0x90926b8ccb6dd565950f2955f81921725b3a394f'
  is: empty
  says: the presale signer has no code at the block
  for:
  - notes
- id: owner
  call: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  fn: owner()(address)
  is: '0x243aedea472a851a8e530303283cfb3db200e9e3'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x243aedea472a851a8e530303283cfb3db200e9e3'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: ownernonce
  nonce: '0x243aedea472a851a8e530303283cfb3db200e9e3'
  min: 3
  says: the owner has sent transactions
  for:
  - what
- id: presaleoff
  call: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 1
  is: false
  says: the presale of token 1 is off at the block
  for:
  - what
- id: supply
  call: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: 0
  says: no token 1 has been minted
  for:
  - what
- id: setstate
  source: '0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b'
  file: ChainFarmers.sol
  lines:
  - 400
  - 408
  has: tokenPresaleSaleActive[_tokenId] = _saleActiveState;
  says: the owner can turn the presale back on
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-73f79f63, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ChainFarmers presale mints need an ECDSA signature from one stored signer; the owner replaces
    it with setPresaleSignerAddress and can reopen the dormant presale. PQ-17, INFORMATIONAL (re-rated from LOW).
    Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires the ecrecover of the hash to equal presaleSignerAddress (ChainFarmers.sol:508-509, 558-561); setPresaleSignerAddress (389-395) is onlyOwner and the owner is a live EOA"
  claims: "c0e08f089acd0176805832e57cc048a6cb90aeced95d20deff795b1b71ad399c"
related: []
---

## What happens

Presale mints need an ECDSA signature from one stored signer key, which the owner can replace. If that signer's account takes real code, presale mints fail; an EIP-7702 delegation still works. At the block the presale of token 1 is off and none is minted; the owner can reopen it.

## Evidence

- [presaleMint](https://etherscan.io/address/0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b#code) mints only when the recovered address equals the stored presale signer.
- [setPresaleSignerAddress](https://etherscan.io/address/0x73f79f6393f85efc2d71ca4bdab03dac6a8d0f3b#code) lets the [owner](https://etherscan.io/address/0x243aedea472a851a8e530303283cfb3db200e9e3) replace that key.

## Reviewer notes

### Mechanism

presaleMint (lines 515-572) checks sale state, limits and price, requires _messageHash to equal keccak256(msg.sender, maximumAllowedMints, tokenId), then verifySignerAddress (lines 503-510) recovers the eth-signed hash with OpenZeppelin ECDSA (ecrecover, ECDSA.sol line 157) and compares it with presaleSignerAddress (storage slot 9, 0x90926b8ccb6dd565950f2955f81921725b3a394f, no code, nonce 0 at the block). setPresaleSignerAddress (lines 389-395, onlyOwner) replaces the key. The owner 0x243aedea...e9e3 has no code and nonce 3. At the block tokenPresaleSaleActive(1) and tokenPublicSaleActive(1) are false, totalSupply(1) is 0, the contract is not paused and holds no ETH; setTokenPresaleState (lines 400-408, onlyOwner) can reopen the presale. Other token ids were not enumerated (their state is in mappings only logs could list).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature selector 0x1626ba7e, and verifySignerAddress compares the recovered address only (lines 503-510).
- Ruled out: a direct path for the signer: presaleMint has no branch without a signature; mintToken is a separate public sale with its own price and state.
- Ruled out: a rated issue: OpenZeppelin ECDSA calls ecrecover with all gas, so no fixed gas amount; the dossier lists no replays and no calls in the 90 days to the block.
- Ruled out: a closed path: the presale is off at the block, but the owner is an account without code that has sent transactions and can call setTokenPresaleState.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
