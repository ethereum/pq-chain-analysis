---
id: emily-be216d85-fixed-signer
format: 2
title: Emily presale stops allowlist mints if its signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Allowlist mints stop only if the fixed signing key moves to real code; the owner can still open the
  public sale.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a'
  name: Emily
  code: verified
  code_url: https://etherscan.io/address/0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed9c25a67d3119f8c3240d97d3073d7531442ba0'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the allowlist signing key a plain account while the presale runs, or open the public sale before that
  key takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a'
  file: contracts/Token.sol
  line: 285
  has: recoverSigner(_hash, _signature) == signatureVerifier,
  says: presaleMint requires the recovered signer to equal signatureVerifier
  for:
  - evidence-1
  - justification
  - what
- id: key
  source: '0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a'
  file: contracts/Token.sol
  lines:
  - 131
  - 132
  has: 0xFe8A2eFF1B555FF0d5C61A0c80eE68b4DFb45633;
  says: signatureVerifier is set at declaration to a fixed address
  for:
  - evidence-1
  - justification
  - what
- id: teamkey
  source: '0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a'
  file: contracts/Token.sol
  line: 130
  has: //dummy address that we use to sign the mint transaction
  says: the team signs the mint approvals with this key
  for:
  - action
- id: slot
  storage: '0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a'
  slot: 32
  is: '0x000000000000000000000000fe8a2eff1b555ff0d5c61a0c80ee68b4dfb45633'
  says: the stored signatureVerifier at the block is 0xfe8a...5633
  for:
  - what
- id: state
  call: '0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a'
  fn: saleState()(uint8)
  is: '2'
  says: the sale is in its presale state at the block
  for:
  - what
- id: sender
  source: '0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a'
  file: contracts/Token.sol
  line: 293
  has: _safeMint(msg.sender, _number);
  says: the buyer who sends the call and submits the signature receives the mint
  for:
  - what
- id: switch
  source: '0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a'
  file: contracts/Token.sol
  line: 219
  has: function switchToPublicSale() public onlyOwner {
  says: the owner can open the public sale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: public
  source: '0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a'
  file: contracts/Token.sol
  line: 339
  has: function publicSaleMint(uint256 number) public payable {
  says: publicSaleMint takes no signature
  for:
  - evidence-2
  - what
- id: owner
  call: '0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a'
  fn: owner()(address)
  is: '0xed9c25a67d3119f8c3240d97d3073d7531442ba0'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: ownernonce
  nonce: '0xed9c25a67d3119f8c3240d97d3073d7531442ba0'
  is: 95
  says: the owner has sent transactions
  for:
  - action
- id: withdraw
  source: '0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a'
  file: contracts/Token.sol
  line: 422
  has: function withdraw() public onlyOwner {
  says: only the owner withdraws the sale proceeds, to the team's wallets
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: signercode
  code: '0xfe8a2eff1b555ff0d5c61a0c80ee68b4dfb45633'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-be216d85, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Emily: presaleMint accepts a buyer only with a signature from a key fixed in the code (slot 32),
    with no setter, no ERC-1271 path, and a revert on a failed recovery; buyers send it; the presale is open (196
    of 1,000 minted), and the owner can open the public sale, which needs no signature; only the owner withdraws,
    0 ETH held (whose operator). PQ-17 INFORMATIONAL with unfixed: third-party under the owner''s PQ-17 ruling of
    2026-12-19. Refuter agrees; no corrections.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Emily: presaleMint accepts a buyer only with a signature from a key fixed in the code (slot 32), with no setter, no ERC-1271 path, and a revert on a fa"
  claims: "09b3a55bcc27ffa4ce1b15019a3ef2a1a74e7fbbe9f1c34023a2ba0de4434214"
related: []
---

## What happens

This NFT's presale is open and mints only for buyers who submit a signature from one key fixed in the code. If that key's account takes real code, buyers cannot make it vouch and allowlist mints stop; an EIP-7702 delegation keeps working. The owner can still open a public sale with no signature.

## Evidence

- [presaleMint](https://etherscan.io/address/0xbe216d8511d6ec707bc6ab24d814f63c68e4e83a#code) requires the recovered signer to equal signatureVerifier, an address set at declaration.
- The [owner](https://etherscan.io/address/0xed9c25a67d3119f8c3240d97d3073d7531442ba0) can call switchToPublicSale; publicSaleMint takes no signature.

## Reviewer notes

### Mechanism

presaleMint (Token.sol 269-295) and genesisMint (241-266) call recoverSigner (224-233: ECDSA.recover of an eth_sign digest of a caller-supplied hash) and require the result to equal signatureVerifier, a private address initialized at declaration (line 131-132; storage slot 32 holds 0xfe8a...5633 at the block). No function in the source assigns signatureVerifier, and the contract is not a proxy. The minted tokens go to msg.sender, the buyer, who submits the signature and pays. Sale state is monotonic: genesis launched (slot 34), presale launched (slot 35), public sale not launched (slot 36 is zero), so saleState() is Presale and presaleMint is the live signed path. switchToPublicSale (219-222, onlyOwner) opens publicSaleMint (339-364), which checks no signature. withdraw (422-442, onlyOwner) sends the sale proceeds to the team wallets; the contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: recoverSigner uses ECDSA.recover only (lines 224-233).
- Ruled out: a setter for signatureVerifier: none in the verified source; changeVariable (496-498) writes the unrelated 'variable' slot 33.
- Ruled out: path closed: saleState() is 2 (Presale) at the block and the owner 0xed9c...2ba0 is an account with no code and nonce 95.
- Ruled out: the signing key already has code: eth_getCode of 0xfe8a...5633 is empty and its nonce is 0, so it is presumed live.
- Ruled out: genesisMint is also signed but closed for good: saleState cannot return to GenesisSale once presaleLaunchTime is set.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
