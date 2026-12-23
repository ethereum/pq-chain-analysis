---
id: pixiedust-d6b788c3-rotate-signer-before-migrating
format: 2
title: Pixie Dust presale stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the presale signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6b788c38e36554fd51dc55635d76bc336834a01'
  name: PixieDust
  label: 'Pixie Dust: PXDST Token'
  code: verified
  code_url: https://etherscan.io/address/0xd6b788c38e36554fd51dc55635d76bc336834a01#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaae4ac8e4d1ff3aee7a928f7673a7f300ca8838f'
value:
  usd: 271
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Set a new presale signer with setPresaleSignerAddress before the current signer's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd6b788c38e36554fd51dc55635d76bc336834a01'
  file: PixieDust.sol
  lines:
  - 345
  - 347
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with the stored presale signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xd6b788c38e36554fd51dc55635d76bc336834a01'
  file: PixieDust.sol
  lines:
  - 384
  - 387
  has: verifySignerAddress(messageHash, signature),
  says: presaleMint requires the signer check to pass
  for:
  - evidence-1
  - what
- id: signer
  storage: '0xd6b788c38e36554fd51dc55635d76bc336834a01'
  slot: '0xd'
  is: '0x000000000000000000000000701fb7dad15c23d80b539b70b0b92b61bf9db167'
  says: the stored presale signer is 0x701f...b167
  for:
  - what
- id: setter
  source: '0xd6b788c38e36554fd51dc55635d76bc336834a01'
  file: PixieDust.sol
  lines:
  - 329
  - 335
  has: presaleSignerAddress = _presaleSignerAddress;
  says: the owner can replace the presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd6b788c38e36554fd51dc55635d76bc336834a01'
  fn: owner()(address)
  is: '0xaae4ac8e4d1ff3aee7a928f7673a7f300ca8838f'
  says: the owner that can call the setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presale
  call: '0xd6b788c38e36554fd51dc55635d76bc336834a01'
  fn: isPresaleActive()(bool)
  is: 'false'
  says: the presale is off at the block
  for:
  - what
- id: public
  call: '0xd6b788c38e36554fd51dc55635d76bc336834a01'
  fn: isPublicSaleActive()(bool)
  is: 'true'
  says: the public sale is open at the block
  for:
  - notes
- id: state
  source: '0xd6b788c38e36554fd51dc55635d76bc336834a01'
  file: PixieDust.sol
  lines:
  - 276
  - 282
  has: isPresaleActive = _saleActiveState;
  says: the owner can turn the presale on again
  for:
  - what
- id: withdraw
  source: '0xd6b788c38e36554fd51dc55635d76bc336834a01'
  file: PixieDust.sol
  lines:
  - 428
  - 435
  has: function withdraw() external nonReentrant onlyOwner {
  says: the ETH held is mint proceeds the owner withdraws to its payout addresses
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd6b788c38e36554fd51dc55635d76bc336834a01'
  is: '150000000000000000'
  says: the contract holds 0.15 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d6b788c3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PixieDust''s presale accepts only an ECDSA signature from one stored signer, which the owner
    (a live key) replaces with setPresaleSignerAddress; the presale is off but can reopen: INFORMATIONAL under PQ-17
    (was LOW); whose operator. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint gates on ECDSA recovery of presaleSignerAddress only (PixieDust.sol:340-348, 384-387); onlyOwner setPresaleSignerAddress (329-335) and setPresaleState (276-282) hold"
  claims: "5cdbda8dfabc953f16490b70bdecd01c3ef113903e716f6fb76d37db11dbec66"
related: []
---

## What happens

The Pixie Dust presale mints only with an ECDSA signature from one stored signer key. If that key's account moves to real code, presale mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working. The presale is off now; the owner can reopen it.

## Evidence

- [presaleMint](https://etherscan.io/address/0xd6b788c38e36554fd51dc55635d76bc336834a01#code) requires the signature to recover the stored presale signer.
- [setPresaleSignerAddress](https://etherscan.io/address/0xd6b788c38e36554fd51dc55635d76bc336834a01#code) lets the owner replace that signer.

## Reviewer notes

### Mechanism

presaleMint (lines 353-394) checks isPresaleActive, per-transaction and per-address caps, the presale supply cap of 3,333 and the price, requires messageHash to equal keccak256(abi.encode(msg.sender, maximumAllowedMints)), then verifySignerAddress (lines 340-348) compares presaleSignerAddress with the ECDSA recovery of the eth-signed hash. presaleSignerAddress sits in storage slot 13 and holds 0x701f...b167, an account with no code and nonce 0 at the block. setPresaleSignerAddress (lines 329-335, onlyOwner) replaces it; the owner 0xaae4...838f is an account without code with nonce 89. setPresaleState (lines 276-282, onlyOwner) reopens the presale; 1,570 tokens are minted, below the presale cap.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignerAddress uses only ECDSA recover (lines 340-348).
- Ruled out: a closed path: the presale is off but the owner, a live account, can turn it on with setPresaleState, and supply is below the presale cap.
- Ruled out: something that breaks with nobody migrating: the recovery goes through the library with all gas, no fixed gas amount, and the dossier lists no replays.
- Ruled out: a direct path: the public mint and the owner's gift mint without a signature, but neither is the presale's allowlist price.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
