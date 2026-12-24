---
id: chewyhk-9b0e46e8-fixed-signer
format: 2
title: CHEWYHK paid mint stops if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d'
  name: CHEWYHK
  code: verified
  code_url: https://etherscan.io/address/0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2e2c7099da471f09886e7425d0c1073ed34eb4ce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code while the paid mint is open; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: const
  source: '0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d'
  file: contracts/chewy-mainnet/EIP712Whitelist.sol
  line: 9
  has: address private constant SIGNER_ADDRESS= 0x2e2C7099da471f09886e7425D0C1073ed34EB4Ce;
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d'
  file: contracts/chewy-mainnet/EIP712Whitelist.sol
  lines:
  - 25
  - 26
  has: bool isSigner = signer == SIGNER_ADDRESS;
  says: the signature is recovered with ECDSA and compared with the constant signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d'
  file: contracts/chewy-mainnet/chewy.sol
  line: 82
  has: require(simpleVerify(signature), "Invalid Signature");
  says: privateMint requires the signature check
  for:
  - evidence-1
  - justification
  - what
- id: price
  source: '0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d'
  file: contracts/chewy-mainnet/chewy.sol
  line: 19
  has: uint256 public constant PRICE = 2 ether;
  says: each token costs 2 ETH
  for:
  - what
- id: supply
  source: '0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d'
  file: contracts/chewy-mainnet/chewy.sol
  line: 20
  has: uint256 public constant MAX_SUPPLY = 100;
  says: at most 100 tokens
  for:
  - what
- id: airdrop
  source: '0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d'
  file: contracts/chewy-mainnet/chewy.sol
  line: 62
  has: function airDrop(address[] calldata recievers) external onlyOwner {
  says: the owner mints without a signature
  for:
  - evidence-2
  - justification
  - what
- id: onsale
  call: '0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d'
  fn: onSale()(bool)
  is: 'true'
  says: the paid mint is open at the block
  for:
  - what
- id: minted
  call: '0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d'
  fn: tokenIdCurrent()(uint256)
  is: '4'
  says: 4 tokens have been minted
  for:
  - what
- id: owner
  call: '0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d'
  fn: owner()(address)
  is: '0x2e2c7099da471f09886e7425d0c1073ed34eb4ce'
  says: the owner is the signer address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x2e2c7099da471f09886e7425d0c1073ed34eb4ce'
  is: empty
  says: the signer has no code at the block
  for:
  - action
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d'
  is: '0'
  says: the contract holds no ETH
  for:
  - justification
- id: released
  call: '0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d'
  fn: totalReleased()(uint256)
  is: '8000000000000000000'
  says: 8 ETH has been paid out to the payees
  for:
  - notes
- id: "who-sends"
  source: "0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d"
  file: "contracts/chewy-mainnet/chewy.sol"
  line: 85
  has: "_safeMint(msg.sender);"
  says: "privateMint acts for its sender: the user sends it with the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-9b0e46e8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CHEWYHK NFT (verified): paid privateMint accepts only signatures from a constant signer, which
    is also the owner; no ERC-1271, setter or upgrade path. Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL;
    the owner can still mint with airDrop; sale open, 4 of 100 minted, holds 0 ETH, payouts use full-gas sendValue.
    whose empty. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all checks ok at block 26438999: privateMint requires ECDSA.recover equal to constant SIGNER_ADDRESS with no setter and no proxy; owner airdrop does not replace the users' signed path (PQ-17)"
  claims: "c114d10f76daddbcc4dec16770cd1a6c99a31649d43aba008bd214338f88d24f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "3649884ba038c088e3528077dd3a18baaada06d7abe6b4711ce7601cdd99b1e3"
related: []
---

## What happens

CHEWYHK sells up to 100 NFTs at 2 ETH each by a mint that needs a signature from one key fixed in the code; 4 are minted. If its account takes real code, the paid mint stops for good and buyers cannot make it vouch; a 7702 delegation still works. The owner, the same account, can still airdrop.

## Evidence

- The [verified source](https://etherscan.io/address/0x9b0e46e80d6d35f0722c11306c1bf454f2d13a6d#code) recovers the mint signature with ECDSA and compares it with a constant signer address.
- The [owner](https://etherscan.io/address/0x2e2c7099da471f09886e7425d0c1073ed34eb4ce) is the signer address, an account without code, and can mint for free with airDrop.

## Reviewer notes

### Mechanism

privateMint (chewy.sol, lines 76-87) checks onSale, the quantity, the supply cap of 100 and 2 ETH per token, then requires simpleVerify(signature). simpleVerify (EIP712Whitelist.sol, lines 16-27) builds an EIP-712 digest over the constant SIGNER_ADDRESS, recovers it with OpenZeppelin ECDSA.recover and compares the result with that constant. No function replaces the constant and the contract is not a proxy. Under EIP-8151 the recovery returns nothing once that address has real code, so privateMint reverts. airDrop (onlyOwner, msg.sender check) and toggleSaleStatus stay usable by the owner, which is the same address. Paid ETH goes to the PaymentSplitter payees through release, which needs no signature; 8 ETH has been released and the contract holds 0 ETH. Amended text: buyers send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: simpleVerify has none (EIP712Whitelist.sol, lines 16-27).
- Ruled out: a voided voucher (rated finding): a buyer pays only in the same call that checks the signature, so no buyer has acted on a signature before it is checked.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, Solidity's ecrecover, which forwards the available gas.
- Ruled out: locked funds: the contract holds 0 ETH at the block, 8 ETH has been released, and payees withdraw with release, which checks no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
