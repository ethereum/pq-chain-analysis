---
id: theplagueupgradeablev5-c379e535-rotate-signer-before-migrating
format: 2
title: Token metadata upgrades stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can set a new signer with setSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc379e535caff250a01caa6c3724ed1359fe5c29b'
  name: ThePlagueUpgradeableV5
  project: plaguebrands
  code: verified
  code_url: https://etherscan.io/address/0xab71562738af4a284a52782507db8fb47462c3da#code
  proxy_of: '0xab71562738af4a284a52782507db8fb47462c3da'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8c3421cbeefc25f3e4db6764f50d851865c8942d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setSigner with a new key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  lines:
  - 892
  - 908
  has: upgradeSigner != ecrecover( getDigest( _tokenId, _cost, _metadata, metadata[_tokenId], _deadline ), _v, _r,
    _s )
  says: _setMetadata compares the stored upgradeSigner with the raw ecrecover result over the metadata digest
  for:
  - evidence-1
  - justification
  - what
- id: reject
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  lines:
  - 906
  - 908
  has: ) { revert InvalidSignature(); }
  says: when the recovered address differs from the signer the call reverts InvalidSignature
  for:
  - evidence-1
  - what
- id: stored
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  line: 125
  has: address public upgradeSigner;
  says: the signer is one address kept in storage
  for:
  - what
- id: write
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  line: 920
  has: metadata[_tokenId] = _metadata;
  says: after the signature check and the payment, _setMetadata writes the token's metadata entry
  for:
  - what
- id: entry
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  lines:
  - 802
  - 812
  has: ) external onlyTokenOwner(_tokenId) { _setMetadata(_r, _s, _tokenId, _cost, _v, _deadline, _metadata); }
  says: setMetadata is open to the token's owner and goes to _setMetadata
  for:
  - what
- id: token-owner
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  line: 762
  has: if (ownerOf(tokenId) != msg.sender) revert NotOwner();
  says: onlyTokenOwner reverts unless the caller owns the token
  for:
  - what
- id: entry-delegate
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  lines:
  - 824
  - 835
  has: ) external isDelegate(_vault) { _setMetadata(_r, _s, _tokenId, _cost, _v, _deadline, _metadata); }
  says: delegatedSetMetadata is open to a delegate of the named vault and goes to _setMetadata
  for:
  - notes
- id: delegate-check
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  lines:
  - 136
  - 141
  has: require(isDelegateValid, "Invalid delegate-vault pairing");
  says: isDelegate asks the stored delegation registry whether the caller acts for the vault
  for:
  - notes
- id: deadline
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  line: 890
  has: if (block.timestamp > _deadline) revert Expired();
  says: a signature is refused after the deadline it signs
  for:
  - what
- id: pay
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  lines:
  - 910
  - 918
  has: '!IERC20(erc20RewardsAddress).transferFrom( _msgSender(), treasury, _cost )'
  says: the call pulls the signed cost in the rewards token from the caller to the treasury, or reverts
  for:
  - what
- id: uri
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  lines:
  - 673
  - 679
  has: bytes(_metadata).length > 0 ? _metadata
  says: tokenURI returns the token's own metadata entry when one is set
  for:
  - notes
- id: setter
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  lines:
  - 770
  - 772
  has: function setSigner(address _upgradeSigner) external onlyOwner { upgradeSigner = _upgradeSigner; }
  says: setSigner writes a new signer and carries onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 56
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner reverts unless the caller is the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-rewards
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  lines:
  - 658
  - 662
  has: ) external onlyOwner { erc20RewardsAddress = _erc20RewardsAddress; }
  says: the owner sets the token the metadata fee is paid in
  for:
  - notes
- id: set-treasury
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  lines:
  - 778
  - 780
  has: function setTreasury(address _treasury) external onlyOwner { treasury = _treasury; }
  says: the owner sets the treasury the metadata fee goes to
  for:
  - notes
- id: team
  source: '0xab71562738af4a284a52782507db8fb47462c3da'
  file: contracts/ThePlagueUpgradeableV5.sol
  line: 48
  has: '@custom:website https://www.plaguebrands.io/'
  says: the verified source names its team's website, plaguebrands.io
  for:
  - project
- id: proxy-upgrade
  source: '0xc379e535caff250a01caa6c3724ed1359fe5c29b'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 91
  - 93
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's admin can point it at new code with upgradeTo
  for:
  - notes
- id: no-1271
  bytecode: '0xab71562738af4a284a52782507db8fb47462c3da'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-shifted
  bytecode: '0xab71562738af4a284a52782507db8fb47462c3da'
  has: 0b135d3f
  absent: true
  says: the implementation's code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-1
- id: impl
  storage: '0xc379e535caff250a01caa6c3724ed1359fe5c29b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ab71562738af4a284a52782507db8fb47462c3da'
  says: the proxy's EIP-1967 implementation slot holds 0xab71...c3da
  for:
  - what
- id: admin-slot
  storage: '0xc379e535caff250a01caa6c3724ed1359fe5c29b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008c3421cbeefc25f3e4db6764f50d851865c8942d'
  says: the proxy's EIP-1967 admin slot holds 0x8c34...942d, the address that can upgrade it
  for:
  - notes
- id: signer
  call: '0xc379e535caff250a01caa6c3724ed1359fe5c29b'
  fn: upgradeSigner()(address)
  is: '0x2636f4f0a6268aabfe15db6ab9a2dcc4c7c3ad02'
  says: the signer the proxy keeps in storage at the block is 0x2636...ad02
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x2636f4f0a6268aabfe15db6ab9a2dcc4c7c3ad02'
  is: empty
  says: the signer's account has no code, so an ECDSA key controls it
  for:
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xc379e535caff250a01caa6c3724ed1359fe5c29b'
  fn: owner()(address)
  is: '0xea9b1ed511632e48ddd3e5a231cd2f5f3a3a4a9b'
  says: the proxy's owner, who can call setSigner, is 0xea9b...4a9b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xea9b1ed511632e48ddd3e5a231cd2f5f3a3a4a9b'
  is: empty
  says: the owner is an account without code, a key that can still send setSigner
  for:
  - evidence-3
  - justification
  - what
- id: rewards
  call: '0xc379e535caff250a01caa6c3724ed1359fe5c29b'
  fn: erc20RewardsAddress()(address)
  is: '0x726516b20c4692a6bea3900971a37e0ccf7a6bff'
  says: the token the metadata fee is paid in is 0x7265...6bff at the block
  for:
  - what
- id: rewards-code
  code: '0x726516b20c4692a6bea3900971a37e0ccf7a6bff'
  is: contract
  says: the fee token is a contract, so the payment step can run
  for:
  - what
- id: fee-to
  source: '0x726516b20c4692a6bea3900971a37e0ccf7a6bff'
  file: contracts/extensions/ERC20Taxable.sol
  lines:
  - 234
  - 243
  has: 'require(recipient != address(0), "ERC20: transfer to the zero address"); _beforeTokenTransfer(sender, recipient,
    amount);'
  says: the fee token's transfer needs a non-zero recipient and the payer's balance, then runs its hook
  for:
  - what
- id: fee-hook
  source: '0x726516b20c4692a6bea3900971a37e0ccf7a6bff'
  file: contracts/extensions/ERC20Taxable.sol
  lines:
  - 355
  - 359
  has: function _beforeTokenTransfer( address from, address to, uint256 amount ) internal virtual {}
  says: the fee token's transfer hook is empty, so it has no pause or block list of its own
  for:
  - what
- id: treasury
  call: '0xc379e535caff250a01caa6c3724ed1359fe5c29b'
  fn: treasury()(address)
  is: '0xb39af34781a55404803b1d087c113dc787e229ef'
  says: the treasury the fee goes to is set at the block, 0xb39a...29ef
  for:
  - what
- id: supply
  call: '0xc379e535caff250a01caa6c3724ed1359fe5c29b'
  fn: totalSupply()(uint256)
  is: 6562
  says: the collection's supply is not zero at the block, so holders can call setMetadata
  for:
  - what
- id: registry
  call: '0xc379e535caff250a01caa6c3724ed1359fe5c29b'
  fn: delegationRegistryAddress()(address)
  is: '0x00000000000000447e69651d841bd8d104bed493'
  says: the delegation registry the delegated entry asks is set at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c379e535, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ThePlagueUpgradeableV5 proxy: a token''s metadata link changes only with a raw-ecrecover signature
    of the stored signer (no ERC-1271 path); the owner, an account without code, replaces the key with setSigner.
    Open at the block: signer set and without code, fee token and treasury set, tokens in supply. PQ-17 INFORMATIONAL:
    the owner sets a new signer before the key''s account takes real code. The team name rests on the website line
    of the verified source. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _setMetadata reverts unless ecrecover returns the stored signer (lines 881-924); owner-only setSigner replaces it; no ERC-1271; stated open: signer and owner without code, fee token and treasury set"
  claims: "7825ee4286cc79622e518824cf6240eea90d284ec9ae9496ee083a5861a0cf5e"
related: []
---

## What happens

A token's own metadata link changes only with an ECDSA signature from the signer kept in storage. If that signer's account takes real code, the change is refused until the owner sets a new signer; an EIP-7702 delegation keeps working. At the block the signer has no code and the path is open.

## Evidence

- [_setMetadata](https://etherscan.io/address/0xab71562738af4a284a52782507db8fb47462c3da#code) reverts unless ecrecover returns the stored signer; the code never asks the signer's account.
- [setSigner](https://etherscan.io/address/0xab71562738af4a284a52782507db8fb47462c3da#code) replaces the signer, and only the owner can call it.
- The signer at the block is [0x2636…ad02](https://etherscan.io/address/0x2636f4f0a6268aabfe15db6ab9a2dcc4c7c3ad02), an account without code; the owner's account has no code either.

## Reviewer notes

### Mechanism

The proxy runs ThePlagueUpgradeableV5 (0xab71...c3da). setMetadata (contracts/ThePlagueUpgradeableV5.sol, lines 802-812) requires the caller to own the token (line 762); delegatedSetMetadata (824-835) requires the caller to be a registered delegate of the vault it names (136-141). Both call _setMetadata (881-924): it reverts Expired after the signed deadline (890), reverts InvalidSignature unless ecrecover over the EIP-712 digest of token id, cost, new and current metadata and deadline returns upgradeSigner (892-908), pulls the cost in the rewards token from the caller to the treasury (910-918) and writes metadata[tokenId] (920), which tokenURI returns in place of the base link (673-679). The digest's domain holds the proxy's own address (929-940). upgradeSigner is storage (line 125); setSigner (770-772, onlyOwner) replaces it. Under EIP-8151 ecrecover returns nothing once the signer's account has real code, so every metadata change reverts until the owner calls setSigner; a delegated account still recovers. At the block the signer 0x2636...ad02 and the owner 0xea9b...4a9b have no code, the fee token 0x7265...6bff (FrogCoin, verified) has an empty transfer hook, the treasury is set and the supply is 6,562, so the path is open. The owner's setRewardsAddress (658-662) and setTreasury (778-780) could close and reopen it. The proxy's admin 0x8c34...942d can replace the code (upgradeTo).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _setMetadata compares the raw ecrecover result (lines 892-908), the source has no isValidSignature, and neither selector form is in the implementation's code.
- Ruled out: a metadata change without the signature: metadata[tokenId] is written on line 920 alone, after the check; the owner's setBaseURI (686-688) changes the shared base link, not a token's own entry.
- Ruled out: a lost shortcut instead of a trusted key: the signer has no direct call that does the same act, and the recovered address is compared with a stored key, not with the caller.
- Ruled out: funds behind the signature: the signed path only takes the caller's fee; staking, claiming, transfers and the owner's withdrawFRG (590-592) need no signature.
- Ruled out: the implementation 0xab71...c3da as a card of its own: it was settled as not in use (initializers disabled in its constructor, line 147); this card is the proxy's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
