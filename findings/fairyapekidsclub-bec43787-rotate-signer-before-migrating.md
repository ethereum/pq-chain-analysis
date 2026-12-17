---
id: fairyapekidsclub-bec43787-rotate-signer-before-migrating
format: 2
title: Presale minting stops if the whitelist signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Presale minting works until the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbec43787183a483ee99ee39583108a9202cc3279'
  name: FairyApeKidsClub
  code: verified
  code_url: https://etherscan.io/address/0xbec43787183a483ee99ee39583108a9202cc3279#code
  copies: 1
  upgradeable: 'no'
  admin: '0x910e52f8e3cd2a3266c7a41188736f1cfc511372'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist signer with setWhiteListSigningAddress before that signer's account takes real code.
evidence_level: source
checks:
- id: erc721
  source: '0xbec43787183a483ee99ee39583108a9202cc3279'
  file: FairyApeKidsClub.sol
  line: 16
  has: contract FairyApeKidsClub is ERC721A, Ownable {
  says: the contract is an ERC721A NFT collection
  for:
  - what
- id: mint
  source: '0xbec43787183a483ee99ee39583108a9202cc3279'
  file: FairyApeKidsClub.sol
  lines:
  - 71
  - 97
  has: _safeMint(_msgSender(), _numToMint);
  says: mint is the external entry that mints the NFT after the presale check
  for:
  - what
- id: presale-gate
  source: '0xbec43787183a483ee99ee39583108a9202cc3279'
  file: FairyApeKidsClub.sol
  line: 79
  has: if(state == Status.PRESALE) {
  says: mint runs the whitelist signature check only while the sale state is PRESALE
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xbec43787183a483ee99ee39583108a9202cc3279'
  file: FairyApeKidsClub.sol
  lines:
  - 81
  - 90
  has: whiteListSigningAddress ==
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-call
  source: '0xbec43787183a483ee99ee39583108a9202cc3279'
  file: FairyApeKidsClub.sol
  line: 88
  has: ).recover(_signature),
  says: the signature is recovered with OpenZeppelin ECDSA.recover, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0xbec43787183a483ee99ee39583108a9202cc3279'
  file: ECDSA.sol
  lines:
  - 169
  - 172
  has: if (signer == address(0)) {
  says: ecrecover returning no address is treated as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0xbec43787183a483ee99ee39583108a9202cc3279'
  file: ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid recovery makes the call revert
  for:
  - justification
  - what
- id: setter
  source: '0xbec43787183a483ee99ee39583108a9202cc3279'
  file: FairyApeKidsClub.sol
  lines:
  - 107
  - 109
  has: function setWhiteListSigningAddress(address _signingAddress) external onlyOwner {
  says: setWhiteListSigningAddress, onlyOwner, replaces the stored whitelist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setstate
  source: '0xbec43787183a483ee99ee39583108a9202cc3279'
  file: FairyApeKidsClub.sol
  lines:
  - 112
  - 114
  has: function setSaleState(uint newState) external onlyOwner {
  says: setSaleState, onlyOwner, sets the sale state back to PRESALE
  for:
  - evidence-2
  - what
- id: onlyowner
  source: '0xbec43787183a483ee99ee39583108a9202cc3279'
  file: Ownable.sol
  lines:
  - 42
  - 45
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner can call the setters
  for:
  - action
  - evidence-2
  - what
- id: price
  source: '0xbec43787183a483ee99ee39583108a9202cc3279'
  file: FairyApeKidsClub.sol
  lines:
  - 99
  - 104
  has: return PRESALE_PRICE * _count;
  says: presale charges PRESALE_PRICE and other states charge PRICE
  for:
  - notes
- id: state
  call: '0xbec43787183a483ee99ee39583108a9202cc3279'
  fn: state()(uint8)
  is: 2
  says: the sale state at the block is SALE (2), so the signature check is dormant
  for:
  - evidence-3
  - what
- id: signer
  call: '0xbec43787183a483ee99ee39583108a9202cc3279'
  fn: whiteListSigningAddress()(address)
  is: '0x369cEc2431b1dA17b6A16625513F304423CC33cA'
  says: the stored whitelist signer at the block is 0x369cEc2431b1dA17b6A16625513F304423CC33cA
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x369cec2431b1da17b6a16625513f304423cc33ca'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x369cec2431b1da17b6a16625513f304423cc33ca'
  is: 0
  says: the signer's account has sent no transactions
  for:
  - notes
- id: owner
  call: '0xbec43787183a483ee99ee39583108a9202cc3279'
  fn: owner()(address)
  is: '0x910E52F8e3CD2A3266C7a41188736f1CfC511372'
  says: the owner who can replace the signer and change the sale state
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x910e52f8e3cd2a3266c7a41188736f1cfc511372'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x910e52f8e3cd2a3266c7a41188736f1cfc511372'
  min: 19
  says: the owner has sent at least 19 transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xbec43787183a483ee99ee39583108a9202cc3279'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xbec43787183a483ee99ee39583108a9202cc3279'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: total-supply
  call: '0xbec43787183a483ee99ee39583108a9202cc3279'
  fn: totalSupply()(uint256)
  is: 48
  says: 48 tokens are minted at the block
  for:
  - evidence-3
- id: max-elements
  call: '0xbec43787183a483ee99ee39583108a9202cc3279'
  fn: MAX_ELEMENTS()(uint256)
  is: 10001
  says: the collection cap is 10,001 tokens
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bec43787, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): FairyApeKidsClub presale minting trusts the
    stored whitelist signer key; the owner can replace it with setWhiteListSigningAddress before the signer''s account
    takes real code. At block 26,438,999 the sale is in public SALE state (2), so the presale signature check is
    dormant, but the owner EOA can call setSaleState to switch back to PRESALE. The signer 0x369cEc24... has no
    code and nonce 0; the owner 0x910E52F8... is an EOA with nonce 19; no ERC-1271 path exists. A signer account
    taking real code stops recovering until replaced; an EIP-7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show presale mint recovers ECDSA signer against stored whitelist signer; owner can set signer and sale state; SALE state dormant; no ERC-1271."
  claims: "5869fc6809afb224e28ecc0e34d9843160c8169e12a38c9ea7e92743c0952de5"
related: []
---

## What happens

This NFT's presale mint needs an ECDSA signature from its stored whitelist signer. The sale is in public SALE state, where no signature is needed; the owner can switch it back. If the signer's account takes real code, presale mint fails until the owner replaces it; EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0xbec43787183a483ee99ee39583108a9202cc3279#code) checks the ECDSA signer against the stored whitelist signer in presale; no ERC-1271 path exists.
- [setWhiteListSigningAddress](https://etherscan.io/address/0xbec43787183a483ee99ee39583108a9202cc3279#code) lets the owner replace the signer, and [setSaleState](https://etherscan.io/address/0xbec43787183a483ee99ee39583108a9202cc3279#code) lets the owner switch back to presale.
- The sale is in public SALE state with 48 of 10,001 tokens minted; the signer [0x369c…33cA](https://etherscan.io/address/0x369cec2431b1da17b6a16625513f304423cc33ca) is an account without code.

## Reviewer notes

### Mechanism

mint (contracts/FairyApeKidsClub.sol, lines 71-97) is external payable and runs while state != CLOSED. When state == PRESALE (line 79) it requires whiteListSigningAddress == keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", bytes32(uint256(uint160(msg.sender))))).recover(_signature) (lines 81-90). recover is OpenZeppelin ECDSA.recover: tryRecover calls ecrecover (ECDSA.sol line 169), a zero address becomes InvalidSignature (lines 170-171) and _throwError reverts "ECDSA: invalid signature" (line 27). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so every presale mint reverts until the signer is replaced; an EIP-7702 delegation still recovers. At block 26,438,999 whiteListSigningAddress() is 0x369cEc2431b1dA17b6A16625513F304423CC33cA (no code, nonce 0), state() is 2 (SALE, where the signature check is skipped), totalSupply is 48 of 10,001. setWhiteListSigningAddress (lines 107-109, onlyOwner) replaces the signer; setSaleState (lines 112-114, onlyOwner) can set PRESALE again. The owner 0x910E52F8e3CD2A3266C7a41188736f1CfC511372 has no code and nonce 19. No ERC-1271 selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code holds neither isValidSignature selector, and mint compares only the ECDSA-recovered address (lines 81-90).
- Ruled out: a closed path: state() is 2 (SALE), so the presale check is dormant, but setSaleState is onlyOwner and the owner is an EOA with nonce 19, so the owner can set PRESALE again.
- Ruled out: a direct path for the same act: the public SALE mint needs no signature but charges PRICE (0.1 ETH) instead of the presale price (0.05 ETH); the signer itself has no direct call, so this stays a stored-key notice.
- Ruled out: the key is unset or already a contract: whiteListSigningAddress() is 0x369cEc2431b1dA17b6A16625513F304423CC33cA at the block and its account has no code; its nonce is 0, and a key that never sent a transaction is presumed live.
- Ruled out: a break with nobody migrating: no gas amount is fixed in the code, the recovery is an ordinary ECDSA.recover call with all gas forwarded, and the dossier lists no replays or recoveries for this address.
- Ruled out: an implementation used alone by proxies: the address is not a proxy, has its own name, owner and totalSupply 48, and is the only address running this code (copies 1).
- Ruled out: another recovery site in the source: the only recover call is in mint's presale check; ERC721A has no signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
