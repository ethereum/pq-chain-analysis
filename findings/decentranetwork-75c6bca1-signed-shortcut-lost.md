---
id: decentranetwork-75c6bca1-signed-shortcut-lost
format: 2
title: DecentraNetwork owner's signed trading switch stops if its account has real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut stops, and only if the owner's account takes real code; the direct call
  keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  name: DecentraNetwork
  code: verified
  code_url: https://etherscan.io/address/0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23#code
  copies: 1
  admin: '0x09049c9464bde758dd242c989154bd28445eb38a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setPair or updateSwapEnabled directly from the owner account instead of signing a permit, before it
  takes real code.
evidence_level: source
checks:
- id: sigfn
  source: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  file: DecentraNetwork.sol
  lines:
  - 641
  - 673
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: enableTradingWithPermit builds a fixed digest, recovers with ecrecover and sets the two flags, with no ERC-1271
    branch
  for:
  - justification
  - what
- id: digest
  source: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  file: DecentraNetwork.sol
  lines:
  - 642
  - 666
  has: keccak256(bytes('Enable Trading'))
  says: 'the signed message is fixed: ''Enable Trading'' with nonce 0, bound to this chain and address'
  for:
  - what
- id: recover
  source: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  file: DecentraNetwork.sol
  line: 668
  has: address sender = ecrecover(digest, v, r, s);
  says: the signer is recovered with Solidity's ecrecover built-in
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  file: DecentraNetwork.sol
  line: 669
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal owner(), or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: effect
  source: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  file: DecentraNetwork.sol
  lines:
  - 671
  - 672
  has: tradingActive = true;
  says: the signed call sets tradingActive and swapEnabled to true
  for:
  - what
- id: direct
  source: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  file: DecentraNetwork.sol
  lines:
  - 782
  - 785
  has: function setPair() external onlyOwner {
  says: setPair sets the same two flags for a direct call by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swapdirect
  source: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  file: DecentraNetwork.sol
  lines:
  - 729
  - 731
  has: function updateSwapEnabled(bool enabled) external onlyOwner {
  says: the owner sets swapEnabled on or off by a direct call
  for:
  - action
  - what
- id: onlyowner
  source: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  file: DecentraNetwork.sol
  lines:
  - 28
  - 31
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner address may call an onlyOwner function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  fn: owner()(address)
  is: '0x09049c9464bde758dd242c989154bd28445eb38a'
  says: the owner at the block is 0x09049c9464bde758dd242c989154bd28445eb38a
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0x09049c9464bde758dd242c989154bd28445eb38a'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-3
  - justification
- id: ownernonce
  nonce: '0x09049c9464bde758dd242c989154bd28445eb38a'
  is: 12
  says: the owner account has sent 12 transactions
  for:
  - action
  - evidence-3
- id: trading
  call: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  fn: tradingActive()(bool)
  is: true
  says: tradingActive reads true at the block
  for:
  - evidence-3
  - justification
  - what
- id: swap
  call: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  fn: swapEnabled()(bool)
  is: true
  says: swapEnabled reads true at the block
  for:
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  selector: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - what
- id: valid
  call: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 27
  - '0x0b0d61cfc3a66ee1ae79a3ebcf66e3f8cbb4a28b69eb5246bafe5523863b3507'
  - '0x33c54bc5cc2f2431c756ac3dcfb5002b0cf3189c06d839d8d52ffef2cd692db4'
  is: []
  override:
    '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: with the owner slot holding the signer's address, the signature is accepted
  for:
  - notes
- id: bad-sig
  call: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: a signature that is not the owner's is refused
  for:
  - notes
- id: noproxy
  storage: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: name
  call: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  fn: name()(string)
  is: Decentra Network
  says: this address is the token itself, named Decentra Network
  for:
  - notes
- id: symbol
  call: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  fn: symbol()(string)
  is: DECENTRA
  says: the token's symbol is DECENTRA
  for:
  - notes
- id: supply
  call: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has its supply at this address
  for:
  - notes
- id: ownbal
  call: '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  fn: balanceOf(address)(uint256)
  args:
  - '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  is: 149999999999999999998662669
  says: the contract holds its own tokens from transfer fees
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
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
- who: r-75c6bca1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): DecentraNetwork 0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23''s
    enableTradingWithPermit recovers the signer with ECDSA and requires owner() (DecentraNetwork.sol 668-669), while
    the owner''s direct setPair (782-785) and updateSwapEnabled set the same flags; the signed shortcut stops if
    the owner''s account takes real code and the direct calls keep the same act open. tradingActive and swapEnabled
    are both true at the block; updateSwapEnabled (onlyOwner) can clear swapEnabled, so the path is not closed for
    good. The owner 0x0904...b38a has no code and nonce 12. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-19 holds: enableTradingWithPermit recovers with ecrecover and requires owner() (DecentraNetwork.sol:668-669), while setPair (782-785) sets the same two flags by a direct onlyOwner call."
  claims: "c0917b8bbc98197bbc1f8efa75422ced36568bf5714ec84c84e032d20d2fb648"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-19 holds: enableTradingWithPermit recovers with ecrecover and requires owner() (DecentraNetwork.sol:668-669), while setPair (782-785) sets the same two flags by a direct onlyOwner call."
  claims: "c0917b8bbc98197bbc1f8efa75422ced36568bf5714ec84c84e032d20d2fb648"
related: []
---

## What happens

The owner enables trading and swaps with setPair, or anyone can with the owner's ECDSA signature. An owner account with real code loses the signed way; an EIP-7702 delegation keeps it and the direct call stays. Both flags read true at the block; the owner can turn swaps off with updateSwapEnabled.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23#code) recovers the signer with ecrecover and requires it to equal owner().
- [setPair](https://etherscan.io/address/0x75c6bca1fbc60d4ae6f7f21eb9995464455fad23#code) sets the same two flags for a direct call from the owner, without a signature.
- The owner [0x0904…b38a](https://etherscan.io/address/0x09049c9464bde758dd242c989154bd28445eb38a) has no code at the block and has sent 12 transactions; trading and swaps are already on.

## Reviewer notes

### Mechanism

enableTradingWithPermit (DecentraNetwork.sol, lines 641-673) builds a fixed EIP-712 digest (domain 'Trading Token', version '1', this chain and address; struct Permit('Enable Trading', nonce 0)), recovers the signer with the ecrecover built-in (line 668), requires it to equal owner() (line 669), and sets tradingActive and swapEnabled to true (lines 671-672). setPair (lines 782-785), onlyOwner, sets the same two flags directly; onlyOwner requires the caller to be owner() (lines 28-31). updateSwapEnabled (lines 729-731), onlyOwner, sets swapEnabled. At block 26,438,999 owner() is 0x09049c9464bde758dd242c989154bd28445eb38a (slot 5), an account with no code and nonce 12; both flags read true. tradingActive is only ever assigned true in the source; swapEnabled can be cleared by the owner through updateSwapEnabled, so the signed path stays reopenable and setPair re-enables both directly. Under EIP-8151 the recovery returns nothing for an owner with real code, so the signed call reverts 'Invalid signature'; a 7702 delegation still recovers and the direct calls stay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the stored-signer notice this row was filed under: the recovered address is owner(), and the owner can do the same act by the direct onlyOwner call setPair (lines 782-785), so this is a lost signed shortcut, not a key to rotate.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector is in the runtime code and the signed function (lines 641-673) has no branch on the signer's account.
- Ruled out: a signature that is not the owner's: v=27, r=1, s=1 reverts 'Invalid signature' at the block; the same call with the owner slot overridden to the signer's address is accepted.
- Ruled out: the key state: owner() and slot 5 hold 0x09049c9464bde758dd242c989154bd28445eb38a, an account without code and with nonce 12, so it can sign and call today.
- Ruled out: a break with nobody migrating: the recovery is the ecrecover built-in, which forwards all gas, not a fixed amount; the dossier lists no replay and the study's tables have no leads.
- Ruled out: a closed path: both flags read true; tradingActive is only ever assigned true in the source, while updateSwapEnabled (onlyOwner) can clear swapEnabled, so the path is not closed for good.
- Ruled out: an unused implementation: this address is the token itself (name, symbol, supply checks; EIP-1967 slot empty); it holds its own fee tokens and no ETH.
- Ruled out: a held signature rechecked later: the signature is checked and its effect lands in the same call; the source has no later on-chain check.
- Ruled out: another signed function: the source has one ecrecover (line 668); the Uniswap pair interface's permit is a declaration the contract never calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
