---
id: crosschainswaps-9de8a77d-entry-by-own-signature-only
format: 2
title: NF3 cross-chain swap sellers with real code need a vouching wallet
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer sends and pays, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9de8a77d6419492d145d576146c44b011ae52bba'
  name: CrossChainSwaps
  project: nf3-exchange
  code: verified
  code_url: https://etherscan.io/address/0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61#code
  proxy_of: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7f1f792660088be32cc796c45b8e3db18485ac2d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call a seller's wallet to vouch before sending its signed offer; sellers can still cancel open offers directly.
evidence_level: source
checks:
- id: team
  source: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  file: contracts/crossChainSwaps/CrossChainSwaps.sol
  line: 40
  has: /// @author NF3 Exchange
  says: the verified source names NF3 Exchange as its author
  for:
  - project
  - what
- id: entry
  source: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  file: contracts/crossChainSwaps/CrossChainSwaps.sol
  lines:
  - 110
  - 129
  has: function initializeTrade( TradeOffer calldata _offer, bytes memory offerSignature, ForwardingGas calldata
    _forwardingGas, bytes memory gasSignature ) external payable override whenNotPaused nonReentrant returns (uint64
    sequence) { // perform sanity check _initTradeSanityChecks(
  says: initializeTrade is the external entry and runs the trade sanity checks first
  for:
  - what
- id: recover
  source: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  file: contracts/crossChainSwaps/CrossChainSwapsSignatureUtil.sol
  lines:
  - 171
  - 176
  has: address signer = _hashTypedDataV4(tradeOfferHash).recover(signature); if (_offer.owner != signer) { revert
    SigningUtilsError(
  says: the offer signature is recovered with ECDSA and the call reverts unless it equals the offer's owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: the recovery reads the ecrecover precompile and treats an empty answer as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 88
  - 91
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered,
    RecoverError error) = tryRecover(hash, signature); _throwError(error);
  says: recover reverts when tryRecover reports an invalid signature
  for:
  - what
- id: seller-buyer
  source: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  file: contracts/crossChainSwaps/CrossChainSwaps.sol
  lines:
  - 135
  - 144
  has: 'seller: _offer.owner, buyer: _msgSender(),'
  says: initializeTrade records the offer's owner as the seller and the caller as the buyer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sanity
  source: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  file: contracts/crossChainSwaps/CrossChainSwaps.sol
  lines:
  - 421
  - 423
  has: // verify typed signature _verifyTradeOfferSignature(_offer, _signature); _verifyForwardingGasSignature(_forwardingGas,
    _gasSignature);
  says: the trade sanity checks verify the offer signature and the gas admin signature first
  for:
  - evidence-2
  - what
- id: vault-call
  source: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  file: contracts/crossChainSwaps/CrossChainSwaps.sol
  lines:
  - 146
  - 151
  has: // make external calls to pull funds etc IVault(_state.vaultAddress).receiveAssets( trade, _offer.buyerFees,
    _offer.sellerFees );
  says: only after the checks does initializeTrade call the vault to pull assets
  for:
  - evidence-2
  - what
- id: vault-impl
  storage: '0xe1894b01333c0d9965254542fd74042762cf58fe'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000204fd7979db82941a8db7d770cb70b7b5b5e9a3a'
  says: the configured vault is an EIP-1967 proxy whose implementation is 0x204f…9a3a
  for:
  - notes
- id: vault-buyer
  source: '0x204fd7979db82941a8db7d770cb70b7b5b5e9a3a'
  file: contracts/vault/Vault.sol
  lines:
  - 58
  - 62
  has: _receiveAssets(trade.considerationAssets, trade.buyer);
  says: the vault pulls the buyer's consideration assets, so the buyer who sends loses the deal if the signature fails
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  has: 1626ba7e
  absent: true
  says: the implementation runtime code has no ERC-1271 selector
  for:
  - notes
- id: paused
  call: '0x9de8a77d6419492d145d576146c44b011ae52bba'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block, so initializeTrade is open
  for:
  - notes
- id: owner
  call: '0x9de8a77d6419492d145d576146c44b011ae52bba'
  fn: owner()(address)
  is: '0x96E8B85699D8B51d6E14Fb52D239367A20e9Ecc2'
  says: the owner that holds the onlyOwner setters and can set token types
  for:
  - notes
- id: owner-code
  code: '0x96e8b85699d8b51d6e14fb52d239367a20e9ecc2'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x96e8b85699d8b51d6e14fb52d239367a20e9ecc2'
  says: the owner account has sent transactions, so its key is live
  is: 334
  for:
  - notes
- id: vault
  call: '0x9de8a77d6419492d145d576146c44b011ae52bba'
  fn: vaultAddress()(address)
  is: '0xE1894b01333c0d9965254542Fd74042762cF58FE'
  says: a vault is configured
  for:
  - notes
- id: gas-admin
  call: '0x9de8a77d6419492d145d576146c44b011ae52bba'
  fn: gasSignatureAdmin()(address)
  is: '0x2bCEabA880d5780Ee94E7DF6380c80A921050c15'
  says: a gas signature admin is configured
  for:
  - notes
- id: target
  call: '0x9de8a77d6419492d145d576146c44b011ae52bba'
  fn: targetChainIdToContract(uint16)(address)
  args:
  - 5
  is: '0x459794Fa8188aB84ABfb7F2D3b6149e774A0ad71'
  says: a target contract is registered for wormhole chain 5
  for:
  - notes
- id: set-gas-admin
  source: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  file: contracts/crossChainSwaps/CrossChainSwaps.sol
  lines:
  - 389
  - 393
  has: function setGasSignatureAdmin( address gasSignatureAdmin_ ) external override onlyOwner { _setGasSignatureAdmin(gasSignatureAdmin_);
    }
  says: the owner can replace the gas signature admin
  for:
  - notes
- id: cancel
  source: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  file: contracts/crossChainSwaps/CrossChainSwaps.sol
  lines:
  - 86
  - 96
  has: function cancelTrade( TradeOffer calldata _offer, bytes memory _signature ) external override whenNotPaused
    { // verify signature _verifyTradeOfferSignature(_offer, _signature); // should be called by the owner if (_offer.owner
    != _msgSender()) {
  says: cancelTrade also verifies the offer signature but only the offer's owner may call it
  for:
  - action
- id: whitelist
  call: '0x9de8a77d6419492d145d576146c44b011ae52bba'
  fn: verifyAssetWhitelist(((address,uint8,uint256,uint256)[]))(bool)
  args:
  - - - - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
        - 1
        - 0
        - 0
  is: true
  says: WETH is whitelisted as an ERC-20 at the block, so offers with WETH pass the asset check
  for:
  - notes
- id: relayer
  call: '0x9de8a77d6419492d145d576146c44b011ae52bba'
  fn: wormholeRelayer()(address)
  is: '0x27428DD2d3DD32A4D7f7C497eAaa23130d894911'
  says: the wormhole relayer is configured
  for:
  - notes
- id: set-token-types
  source: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  file: contracts/crossChainSwaps/CrossChainSwaps.sol
  lines:
  - 396
  - 403
  has: function setTokenTypes( address[] calldata _tokens, AssetType[] calldata _types ) external override onlyOwner
    { _setTokenTypes(_tokens, _types);
  says: the owner can whitelist token types
  for:
  - notes
- id: add-target
  source: '0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61'
  file: contracts/crossChainSwaps/CrossChainSwaps.sol
  lines:
  - 374
  - 381
  has: function addTargetContractAddress( address targetContractAddress_, uint16 targetChainId_ ) external override
    onlyOwner { _addTargetContractAddress(targetContractAddress_, targetChainId_);
  says: the owner can register a target contract for another chain
  for:
  - notes
- id: proxy-admin-owner
  call: '0x7f1f792660088be32cc796c45b8e3db18485ac2d'
  fn: owner()(address)
  is: '0x96E8B85699D8B51d6E14Fb52D239367A20e9Ecc2'
  says: the proxy's admin contract is owned by the same owner, so the implementation can be upgraded
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9de8a77d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-182, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NF3 CrossChainSwaps proxy: initializeTrade opens a trade only when the seller''s ECDSA offer signature
    recovers to the offer owner, and the buyer sends the call, so a seller whose account takes real code cannot
    have offers accepted and cannot vouch first. PQ-21 INFORMATIONAL migration notice, unfixed: no-vouch under the
    lead''s ruling of 2026-12-21 (#4194); the seller can cancel or finish open offers first. The owner is an account
    without code (nonce 334) with a ProxyAdmin; the gasSignatureAdmin check is a separate rotation notice. Refuter
    agreed, no objections; no corrections.'
- who: "reader-182"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: initializeTrade recovers the seller's ECDSA offer (lines 171-176) before any call, the buyer is msg.sender; owner and ProxyAdmin live, no ERC-1271; PQ-21 no-vouch."
  claims: "94ddd81df43049b9367fc49119f904e821f74ad54a19597bd8ad479b98309cde"
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends initializeTrade and pays the consideration, so it loses the deal and calls the seller's wallet first; the wallet vouches."
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the buyer sends initializeTrade and pays the consideration, so it calls the seller's wallet first.; checks re-ran on the node at the block"
  claims: "01177e73a078147099aa833f5843879e7233ea2a6edbc132053d59589b9fcaff"
related: []
---

## What happens

NF3's cross-chain swap opens a trade only when the seller signs the offer with ECDSA and a buyer submits it; the offer's owner becomes the seller. The buyer sends the call and pays the consideration, so it loses the deal if the signature fails and calls the seller's wallet first; the wallet vouches.

## Evidence

- The [verified source](https://etherscan.io/address/0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61#code) recovers the offer signature with ECDSA and reverts unless it equals the offer's owner.
- In the same [source](https://etherscan.io/address/0x2d68676c40bf820eb84e3b7d8d77a1c473b08b61#code), the offer's owner becomes the seller and the caller becomes the buyer, and the signature check runs before the vault call.

## Reviewer notes

### Mechanism

initializeTrade (CrossChainSwaps.sol 110-158) calls _initTradeSanityChecks (415-428), which calls _verifyTradeOfferSignature (CrossChainSwapsSignatureUtil.sol 151-177). That hashes the TradeOffer with EIP-712, recovers the signer with ECDSA.recover (ECDSA.sol 88-92, 139-142: ecrecover, address(0) as InvalidSignature, _throwError reverts), and reverts unless _offer.owner equals the signer. initializeTrade sets trade.seller = _offer.owner and trade.buyer = _msgSender() (135-144), then calls the vault's receiveAssets (147-151). Under EIP-8151 the recovery returns nothing for an account with real code, so recover reverts and no buyer can accept the seller's offer. The buyer sends the call and pays the consideration: initializeTrade sets trade.buyer = _msgSender() and the vault pulls the buyer's consideration assets (checks seller-buyer, vault-buyer), so the buyer loses the deal if the signature fails and calls the seller's wallet first; covered by the amended EIP-8151. A second check, _verifyForwardingGasSignature (182-201), compares the signer with gasSignatureAdmin (CrossChainSwaps.sol 426), replaceable by the owner (389-393): a separate rotation notice.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the verified source imports no SignatureChecker and the implementation runtime code has neither 0x1626ba7e nor its shifted form.
- Ruled out: a direct-call entry for the seller: initializeTrade always calls _verifyTradeOfferSignature (CrossChainSwaps.sol 422) and no other external function creates a trade; the others cancel, recover, withdraw, receive messages, or are owner setters.
- Ruled out: the seller sending initializeTrade itself: it does not require buyer != seller, so the offer owner could call it and become the buyer too; a buyer accepting the offer still cannot.
- Ruled out: cancelTrade: it also recovers the offer signature (CrossChainSwaps.sol 91) but requires the offer's owner to be the caller (line 94); after the seller's account takes real code the offer can be neither cancelled nor accepted, and no funds are locked.
- Ruled out: a closed path: paused() is false, the vault, relayer and gas admin are set, targetChainIdToContract(5) is registered, WETH is whitelisted, and the owner (no code, nonce 334) can set token types, register chains and upgrade.
- Covered by the amended text: the buyer sends initializeTrade, pays the consideration and loses the deal (checks seller-buyer, vault-buyer).
- Ruled out: the implementation alone: it runs behind this initialized EIP-1967 proxy (0x2d68…8b61), not by itself.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the buyer sends and pays the consideration, so it calls the seller's wallet first; covered by the amended text, moves to fixed/.
