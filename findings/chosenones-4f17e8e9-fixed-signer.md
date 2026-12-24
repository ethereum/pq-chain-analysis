---
id: chosenones-4f17e8e9-fixed-signer
format: 2
title: ChosenOnes presale stops if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f17e8e976b809408d4aa3485bff9326df8ab505'
  name: ChosenOnes
  code: verified
  code_url: https://etherscan.io/address/0x4f17e8e976b809408d4aa3485bff9326df8ab505#code
  copies: 1
  upgradeable: 'no'
  admin: '0x646c9c404d2d575805ff4b8302a158bad8676412'
value:
  usd: 2978
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the presale closed and sell through the public mint if the presale signer's account moves to real code.
evidence_level: source
checks:
- id: const
  source: '0x4f17e8e976b809408d4aa3485bff9326df8ab505'
  file: contracts/ChosenOnes.sol
  line: 29
  has: address public constant SIGNER = 0x78dF3aC8Bb88eF068A5A0D709f53Dedbd9D1964d;
  says: the signer is a constant fixed in the code
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4f17e8e976b809408d4aa3485bff9326df8ab505'
  file: contracts/ChosenOnes.sol
  line: 74
  has: return SIGNER == hash.recover(signature);
  says: the ECDSA-recovered address is compared with the constant signer and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x4f17e8e976b809408d4aa3485bff9326df8ab505'
  file: contracts/ChosenOnes.sol
  line: 144
  has: require(_matchSigner(hash, signature), "No direct mint");
  says: presaleMint reverts unless the signer matches
  for:
  - evidence-1
  - what
- id: presale
  call: '0x4f17e8e976b809408d4aa3485bff9326df8ab505'
  fn: presaleLive()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - what
- id: sale
  call: '0x4f17e8e976b809408d4aa3485bff9326df8ab505'
  fn: saleLive()(bool)
  is: false
  says: the public sale is closed at the block
  for:
  - what
- id: toggle
  source: '0x4f17e8e976b809408d4aa3485bff9326df8ab505'
  file: contracts/ChosenOnes.sol
  lines:
  - 78
  - 82
  has: function toggleSale(bool _saleLive, bool _presaleLive) external onlyOwner {
  says: the owner sets both sale flags
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x4f17e8e976b809408d4aa3485bff9326df8ab505'
  file: contracts/ChosenOnes.sol
  lines:
  - 112
  - 121
  has: require(saleLive, "Sale closed");
  says: the public mint checks the sale flag, supply and payment, and no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x4f17e8e976b809408d4aa3485bff9326df8ab505'
  fn: owner()(address)
  is: '0x646c9c404d2d575805ff4b8302a158bad8676412'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x646c9c404d2d575805ff4b8302a158bad8676412'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x646c9c404d2d575805ff4b8302a158bad8676412'
  min: 181
  says: the owner has sent transactions, a live key
  for:
  - action
  - what
- id: signercode
  code: '0x78df3ac8bb88ef068a5a0d709f53dedbd9d1964d'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: withdraw
  source: '0x4f17e8e976b809408d4aa3485bff9326df8ab505'
  file: contracts/ChosenOnes.sol
  lines:
  - 103
  - 105
  has: payable(VAULT).transfer(address(this).balance);
  says: the held ETH, the sale proceeds, goes only to the operator's constant vault through the owner
  for:
  - whose
- id: withdrawcall
  call: '0x4f17e8e976b809408d4aa3485bff9326df8ab505'
  fn: withdraw()()
  from: '0x646c9c404d2d575805ff4b8302a158bad8676412'
  reverts: true
  says: withdraw reverts today when the owner calls it
  for:
  - notes
- id: "who-sends"
  source: "0x4f17e8e976b809408d4aa3485bff9326df8ab505"
  file: "contracts/ChosenOnes.sol"
  lines: [137, 147]
  has: "_hashTransaction(msg.sender, tokenQuantity, nonce) == hash,"
  says: "the signed hash names the sender of presaleMint: the buyer sends it"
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
- who: r-4f17e8e9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ChosenOnes (verified): presale mints need a signature from a signer fixed in code (lines 29,
    74, 144) that nothing can replace; both sales are closed at the block but the live owner can reopen them, and
    the public mint needs no signature, so the team can point buyers there: migration notice, INFORMATIONAL (PQ-17),
    down from the study''s LOW. The 1.65 ETH is sale proceeds for the team vault (whose: operator). The refuter
    agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires SIGNER == hash.recover (ChosenOnes.sol:29,74,144) with no setter; toggleSale (78-82) by a live EOA owner reopens sales and mint (112-128) takes no signature"
  claims: "06461e8638498f27063480bf8dbd56358d0823e200683f303571be20af52450e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale buyers send the key's signature and lose the presale mint; SIGNER is a constant; the owner flags the two sales separately; they cannot make the key vouch"
  claims: "472205cd60f1c29268464ff2cacedb2738ae29871556b3b6cf1aa6557f9081b1"
related: []
---

## What happens

ChosenOnes accepts a presale mint only with a signature from one signer address fixed in its code. If its account takes real code, presale buyers lose the mint and cannot make it vouch. Both sales are closed at the block; the owner can reopen each. The public mint needs no signature.

## Evidence

- [presaleMint](https://etherscan.io/address/0x4f17e8e976b809408d4aa3485bff9326df8ab505#code) requires the recovered address to equal the constant signer 0x78dF3aC8Bb88eF068A5A0D709f53Dedbd9D1964d.
- [toggleSale](https://etherscan.io/address/0x4f17e8e976b809408d4aa3485bff9326df8ab505#code) lets the owner open the presale or the public mint, which asks only for payment.

## Reviewer notes

### Mechanism

presaleMint (ChosenOnes.sol, lines 130-158) requires presaleLive, room under batchSupply and MAX_SUPPLY, payment of price per token, then _matchSigner (line 74): the ECDSA-recovered address must equal the constant SIGNER (line 29). The contract is not a proxy and has no setter for SIGNER, so only a new deployment can change it. The owner (an account without code, nonce 181) can call toggleSale (lines 78-82) to open the presale or the public mint(); mint (lines 112-128) checks saleLive, supply and payment only. At the block both flags are false, supply is 43 and batchSupply 111. Mints only emit events (the tokens are minted through Immutable X via mintFor, which is onlyIMX and checks no signature). The signer account has no code at the block. Amended text: presale buyers send the key's signature and lose the presale mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). The owner sets the two sales by separate flags, so the presale can again be the only way to mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: _matchSigner compares the ECDSA result only (line 74).
- Ruled out: a path closed for good: both flags are false, but the owner is an account without code with nonce 181 and can call toggleSale.
- Ruled out: a dependency of the held ETH on the signature: it leaves only through the owner's withdraw() to the constant VAULT (lines 103-105), which needs no signature; that call reverts today when sent from the owner, independent of EIP-8151.
- Ruled out: mintFor (Mintable.sol) is restricted to the imx address and checks no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
