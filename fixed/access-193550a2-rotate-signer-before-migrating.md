---
id: access-193550a2-rotate-signer-before-migrating
format: 2
title: Signed mints of this pass stop if the owner's key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the one signer moves its account to real code; the owner can add another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  name: Access
  code: verified
  code_url: https://etherscan.io/address/0x193550a2cb12b94f6f408027a5a6bbceb9b1553c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdcc199020d8ac58339a07a37a87ad4f305e8fb15'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner and remove the current key before the owner's signing account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  file: contracts/SignatureChecker.sol
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the recovered address must be in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: sigpath
  source: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  file: contracts/Access.sol
  lines:
  - 49
  - 57
  has: bytes memory data = abi.encode(this, msg.sender, tokenId, msg.value);
  says: a mint with a signature checks the caller, the token and the price paid against the signers
  for:
  - evidence-1
  - what
- id: stdprice
  source: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  file: contracts/Access.sol
  line: 62
  has: require(msg.value == tokenPrices[tokenId], "Incorrect value");
  says: a mint without a signature pays the standard price
  for:
  - what
- id: notransfer
  source: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  file: contracts/Access.sol
  line: 131
  has: revert("Transfers disabled");
  says: transfers are disabled
  for:
  - what
- id: rotate
  source: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  file: contracts/SignerManager.sol
  lines:
  - 24
  - 33
  has: function addSigner(address signer) external onlyOwner {
  says: the owner adds and removes signers
  for:
  - action
  - evidence-1
  - justification
- id: withdraw
  source: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  file: contracts/Access.sol
  lines:
  - 150
  - 152
  has: function withdrawETH() public onlyOwner {
  says: the ETH held is mint revenue that only the owner withdraws
  for:
  - whose
- id: owner
  call: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  fn: owner()(address)
  is: '0xdcc199020d8ac58339a07a37a87ad4f305e8fb15'
  says: the owner who can change the signers
  for:
  - action
  - justification
- id: ownercode
  code: '0xdcc199020d8ac58339a07a37a87ad4f305e8fb15'
  is: empty
  says: the owner and signer has no code
  for:
  - justification
- id: ownernonce
  nonce: '0xdcc199020d8ac58339a07a37a87ad4f305e8fb15'
  is: 24
  says: the owner key has sent transactions and is live
  for:
  - justification
- id: setlen
  storage: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer set holds one address
  for:
  - what
- id: signer
  storage: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  slot: '0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0'
  is: '0x000000000000000000000000dcc199020d8ac58339a07a37a87ad4f305e8fb15'
  says: the only signer is the owner's address
  for:
  - action
  - justification
  - what
- id: active
  call: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  fn: mintingActive(uint256)(bool)
  args:
  - 0
  is: true
  says: minting of token 0 is active
  for:
  - what
- id: price
  call: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  fn: tokenPrices(uint256)(uint256)
  args:
  - 0
  is: 20000000000000000
  says: token 0's standard price is 0.02 ETH
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  is: 100000000000000000
  says: the contract holds 0.1 ETH
  for:
  - whose
- id: sigtx
  tx: '0x161fbd719469e3415931e03045cf4e27ed829637efb9621bb44db6e8448c9824'
  to: '0x193550a2cb12b94f6f408027a5a6bbceb9b1553c'
  ok: true
  says: a mint of token 0 with a signature succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-193550a2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Access pass (verified, ethier): the signed lower-price mint checks a signer set holding one key,
    the owner''s (no code, nonce 24), which the owner replaces with addSigner/removeSigner; minting is open (token
    0 at 0.02 ETH) and a buyer can mint unsigned at the standard price. PQ-17, INFORMATIONAL. Refuter agreed; no
    correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Access pass (verified, ethier): the signed lower-price mint checks a signer set holding one key, the owner's (no code, nonce 24), which the owner replaces with addSigner/removeSigner; minting is op..."
  claims: "712ad71e07082e30a448f44702f8cec98585f4da4795104cda8128c9fd7aefe6"
related: []
---

## What happens

Access mints a pass that cannot be transferred; minting of token 0 is open at 0.02 ETH. A buyer can mint at another price signed by a stored signer, today only the owner's key. If that account takes real code, signed mints fail; the 0.02 ETH mint stays open. An EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x193550a2cb12b94f6f408027a5a6bbceb9b1553c#code) checks a signed price with ECDSA against the stored signers; the owner edits that set with addSigner and removeSigner.
- A [signed mint](https://etherscan.io/tx/0x161fbd719469e3415931e03045cf4e27ed829637efb9621bb44db6e8448c9824) of token 0 succeeded.

## Reviewer notes

### Mechanism

mint (Access.sol, lines 32-67) requires a URI, mintingActive[tokenId], no balance for the caller and the max supply if set. With a signature it builds abi.encode(this, msg.sender, tokenId, msg.value), marks the message used and requires that ECDSA.recover of its eth-signed hash is in the signers set (SignatureChecker.sol, lines 25-38 and 73-79). Without one it requires msg.value == tokenPrices[tokenId] (line 62). SignerManager.sol lines 24-33: the owner adds and removes signers. At the block the set holds one address (slot 5 length 1, element slot holds 0xdcc1...fb15), the owner, an account without code (nonce 24). Token 0 has a URI, minting active, price 0.02 ETH, no max supply, 9 minted. toggleMintingActive (owner) can close or reopen minting. The 0.1 ETH held leaves only through withdrawETH to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validSignature only compares ECDSA.recover with the set (SignatureChecker.sol line 78).
- Ruled out: a closed path: token 0 minting is active at the block, and the owner key is live (nonce 24, no code).
- Ruled out: a fixed gas amount or a failure with nobody migrating: the recovery goes through ECDSA.recover with all gas; the dossier lists no replays.
- Ruled out: copies: the dossier lists none; the family has one address.
- Ruled out: a project name: the only copyright lines name the ethier library authors, not this contract's team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
