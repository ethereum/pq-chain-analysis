---
id: mspuiyiovercomegenesis-8125e0f4-rotate-signer-before-migrating
format: 2
title: Whitelist mint passes fail once the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the key holder moves that account to real code, and the owner can install another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  name: MsPuiYiOvercomeGenesis
  code: verified
  code_url: https://etherscan.io/address/0x8125e0f43196cbf99ce7c769877ab9a6557d2803#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2410e7f2eeace425bda7fc83984f902f1cf132a3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 57
impact: liveness
action: Set a new whitelist signer only from an EOA or an EIP-7702 delegation, and rotate the key before that account
  takes real code.
evidence_level: source
checks:
- id: sigcheck
  source: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  file: contracts/MsPuiYiOvercomeGenesis.sol
  lines:
  - 18
  - 24
  has: getSigner(msg.sender, _nonce, _signature) == whitelistSigner,
  says: the mint compares the recovered pass signer with the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  file: contracts/MsPuiYiOvercomeGenesis.sol
  line: 68
  has: return ECDSA.recover(digest, _signature);
  says: the pass is recovered with ECDSA only, with no other scheme
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nopay
  source: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  file: contracts/MsPuiYiOvercomeGenesis.sol
  lines:
  - 36
  - 40
  has: function mint(uint256 _nonce, bytes memory _signature) external isSaleActive isSenderWhitelisted(_nonce,
    _signature) {
  says: 'the mint takes no payment: it is free, gated only by the sale and the pass'
  for:
  - what
- id: mintbody
  source: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  file: contracts/MsPuiYiOvercomeGenesis.sol
  lines:
  - 41
  - 43
  has: require(!hasMinted[msg.sender], "MINTED");
  says: the mint gives one token per address and records the buyer
  for:
  - notes
- id: keyunset
  call: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  fn: whitelistSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the stored whitelist signer is unset at the block
  for:
  - evidence-3
  - what
- id: mintreverts
  call: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  fn: mint(uint256,bytes)
  args:
  - 2633
  - '0xf1a8bda7631bdd7c51cb164052b6509c35b75cc4d38b5ddfce02b0e178efff697526719f6393c942ef0271f48c520c9d1668be86b2bb4963f09baea983c39cbd1c'
  from: '0x9bc08415cb3132501a8c938b19ba9267111707eb'
  reverts_with: XWLIST
  says: a mint carrying the pass of a real buyer still reverts while the key is unset
  for:
  - evidence-3
  - what
- id: rotate
  source: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  file: contracts/MsPuiYiOvercomeGenesis.sol
  lines:
  - 71
  - 73
  has: function setWhitelistSigner(address _address) external onlyOwner {
  says: only the owner can install a new whitelist signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  fn: owner()(address)
  is: '0x2410e7f2eeace425bda7fc83984f902f1cf132a3'
  says: the owner that can replace the signer, at the block
  for:
  - action
  - evidence-2
  - what
- id: ownereoa
  code: '0x2410e7f2eeace425bda7fc83984f902f1cf132a3'
  is: empty
  says: the owner is an account without code, able to send the setter
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownernonce
  nonce: '0x2410e7f2eeace425bda7fc83984f902f1cf132a3'
  is: 21
  says: the owner's account has sent transactions, so it is live
  for:
  - notes
- id: started
  call: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  fn: isSaleActivated()(bool)
  is: true
  says: the sale is active at the block, so the unset key is the only thing stopping a mint
  for:
  - what
- id: gift
  source: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  file: contracts/MsPuiYiOvercomeGenesis.sol
  lines:
  - 46
  - 50
  has: function gift(address[] calldata receivers) external onlyOwner {
  says: the owner can mint to any receiver without a pass
  for:
  - what
- id: sigrecovers
  call: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  fn: getSigner(address,uint256,bytes)(address)
  args:
  - '0x9bc08415cb3132501a8c938b19ba9267111707eb'
  - 2633
  - '0xf1a8bda7631bdd7c51cb164052b6509c35b75cc4d38b5ddfce02b0e178efff697526719f6393c942ef0271f48c520c9d1668be86b2bb4963f09baea983c39cbd1c'
  is: '0x2410e7f2eeace425bda7fc83984f902f1cf132a3'
  says: the pass used in a real mint recovers to the account that owns the contract
  for:
  - evidence-2
- id: minttx
  tx: '0xb880baec8ecf99d256dbb10813e4ee90dacdd34d77c20ae7d3a510982939ea65'
  to: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  ok: true
  says: that mint transaction went through
  for:
  - evidence-2
- id: minted
  call: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  fn: hasMinted(address)(bool)
  args:
  - '0x9bc08415cb3132501a8c938b19ba9267111707eb'
  is: true
  says: the sender of that transaction minted through this contract
  for:
  - evidence-2
- id: zerorevert
  source: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 155
  has: return (address(0), RecoverError.InvalidSignature);
  says: the library returns a zero address only as an error
  for:
  - what
- id: throwerr
  source: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 88
  - 92
  has: _throwError(error);
  says: recover reverts on that error instead of returning the zero address
  for:
  - what
- id: no1271
  selector: '0x8125e0f43196cbf99ce7c769877ab9a6557d2803'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 check for a signer whose account has code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8125e0f4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MsPuiYiOvercomeGenesis: a PQ-17 migration notice, kept. mint''s only signed path recovers the pass
    with ECDSA and compares it with whitelistSigner (lines 18-24, 68); the signer is zero at the block, so the mint
    reverts XWLIST (dormant, stated in the card), and the owner 0x2410e7f2 is an account without code with nonce
    21 that can install a new key with setWhitelistSigner. gift lets the owner mint without a pass. No ERC-1271
    path. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint's only signed path recovers the pass with ECDSA and compares it with whitelistSigner (lines 18-24, 68); the signer is unset at the block and the owner, an account without code, can set a new one (setWhitelistSigner, owner), which the card states."
  claims: "d164f823df242868d092d688f0ca375395b543e9a1208fa21c5209383cb6f34d"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: the pass is recovered with OZ ECDSA and compared with the stored whitelistSigner, which is unset (a real 2023 pass still reverts XWLIST), the owner 0x2410\u2026 is a live codeless account that can set a new key and gift tokens without a pass, and no ERC-1271 selector exists."
  claims: "d164f823df242868d092d688f0ca375395b543e9a1208fa21c5209383cb6f34d"
related: []
---

## What happens

The free mint takes a pass signed by one stored key, checked with ECDSA. That key is unset at the block, so mint reverts; the owner can set another at any time. A key whose account takes real code no longer recovers, so passes fail; the owner can still gift tokens without a pass.

## Evidence

- [The verified source](https://etherscan.io/address/0x8125e0f43196cbf99ce7c769877ab9a6557d2803#code) recovers each pass with ECDSA and requires the stored whitelist signer (lines 20 and 68).
- [A real mint](https://etherscan.io/tx/0xb880baec8ecf99d256dbb10813e4ee90dacdd34d77c20ae7d3a510982939ea65) succeeded with a pass that recovers to 0x2410e7f2eeace425bda7fc83984f902f1cf132a3, the account that owns the contract.
- [At the block](https://etherscan.io/address/0x8125e0f43196cbf99ce7c769877ab9a6557d2803) the stored signer is zero, so mint reverts; the owner, an account without code, can set a new one.

## Reviewer notes

### Mechanism

mint (MsPuiYiOvercomeGenesis.sol lines 36-44) is the contract's only signed function. Its modifiers require isSaleActivated() (lines 26-29, 52-54) and getSigner(msg.sender, _nonce, _signature) == whitelistSigner (lines 18-24, line 20). getSigner builds the EIP-712 digest over (buyer, nonce) (lines 65-67) and returns ECDSA.recover(digest, signature) (line 68): OpenZeppelin 4.8's recover, which reverts rather than returning address(0) (ECDSA.sol lines 88-92, 152-157). The body allows one token per address (lines 41-43). whitelistSigner is a plain storage address (line 16) that only the owner replaces, with setWhitelistSigner (lines 71-73). At block 26,438,999 whitelistSigner is zero, and since getSigner returns a non-zero address or reverts, the modifier can never pass: a call to mint with the 2023 pass reverts XWLIST. The owner is 0x2410e7f2eeace425bda7fc83984f902f1cf132a3, an account without code with 21 transactions, so it can install a new key, and the sale is active (isSaleActivated() true), so a fresh buyer with a new pass would mint. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a signer makes every pass revert; an EIP-7702 delegation still recovers. gift (lines 46-50) lets the owner mint to any receiver without a pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer whose account has code: the check is ECDSA.recover only (line 68) and the runtime code holds neither isValidSignature selector (no1271).
- Ruled out: The path closed for good: the key is unset at the block, but setWhitelistSigner is onlyOwner and the owner is an account without code that has sent transactions, and the sale is active, so a new key reopens the mint (rotate, owner, ownereoa, ownernonce, started).
- Ruled out: A second unsigned path for the buyers: the owner's gift mints to any receiver without a pass, so the collection can still be delivered, but a buyer's own claim needs a pass (gift).
- Ruled out: A fixed gas amount on the recovery: the call is ECDSA.recover, which forwards all remaining gas to the ecrecover opcode (line 68), so nothing fails on activation day with nobody migrating.
- Ruled out: A real transaction failing only on its sender's gas limit: the dossier's trace window holds no recovery by this code (window null, family window_calls 0) and it lists no replay, so there is none to cite.
- Ruled out: Another address running this code: the study's family holds this one address (copies 1), so the card is this address's own.
- Ruled out: The earlier row's reading: it placed this contract as its template, a stored key that a function replaces; the key here is the whitelist signer, the same account that owns the contract, and at the block it is unset, which the card states.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
