---
id: hyperminterc1155-2-2-0-6a3174d6-rotate-signer-before-migrating
format: 2
title: Signed buys and transfers stop if the authorisation key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the authorisation key's account takes real code; the contract manager can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  name: HyperMintERC1155_2_2_0
  code: verified
  code_url: https://etherscan.io/address/0x6a3174d69b135c195c390036b4ba34e297eaab0d#code
  copies: 3
  family: e2bb13a36b1b563de9b47d961996f559
  upgradeable: 'no'
  admin: '0xb4a8955a0e3e447f6e223db7d03a911e25280d6c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the authorisation address with setAddresses before the account that signs buys and transfers takes
  real code.
evidence_level: source
checks:
- id: rec-buy
  source: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  lines:
  - 267
  - 271
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress
  says: buyAuthorised reverts unless ECDSA recovers the stored authorisation address
  for:
  - evidence-1
  - justification
  - what
- id: rec-transfer
  source: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  lines:
  - 393
  - 397
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress
  says: transferAuthorised reverts unless ECDSA recovers the stored authorisation address
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: if (signer == address(0))
  says: a recovery that returns no address makes ECDSA.recover revert
  for:
  - what
- id: setter
  source: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  lines:
  - 150
  - 152
  has: external onlyContractManager
  says: setAddresses is restricted to the contract manager
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  source: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  line: 163
  has: addresses = _addresses;
  says: setAddresses writes the new address set, the authorisation address included
  for:
  - action
  - evidence-2
- id: manager-mod
  source: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  file: src/contracts/Ownable_1_0_0.sol
  lines:
  - 99
  - 105
  has: _msgSender() == _contractManager
  says: only the contract manager passes the onlyContractManager check
  for:
  - action
  - what
- id: manager
  call: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  fn: contractManager()(address)
  is: '0xb4a8955a0e3e447f6e223db7d03a911e25280d6c'
  says: the contract manager at the block
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: manager-nonce
  nonce: '0xb4a8955a0e3e447f6e223db7d03a911e25280d6c'
  is: 2238
  says: the contract manager is a live account that has sent 2,238 transactions
  for:
  - notes
- id: authkey
  storage: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  slot: 17
  is: '0xfe5e6a93e44ad07ad96b51e34ad8b11939f7cfb4'
  says: the stored authorisation address at the block
  for:
  - evidence-1
  - what
- id: authkey-code
  code: '0xfe5e6a93e44ad07ad96b51e34ad8b11939f7cfb4'
  is: empty
  says: the authorisation key's account holds no code today
  for:
  - evidence-1
  - justification
- id: config
  call: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  fn: generalConfig()(string,string,string,string,bool,bool,bool,uint256,uint256,uint256,uint256)
  is:
  - Super PUMA Comics (Test)
  - SPComic
  - https://api.hypermint.com/metadata/cfd684fe-8ee3-4ff8-a5e1-936e6827f098
  - https://api.hypermint.com/metadata/cfd684fe-8ee3-4ff8-a5e1-936e6827f098/{id}
  - true
  - false
  - true
  - 0
  - 0
  - 250
  - 500
  says: buying is on, public transfers are off and the public sale date is unset
  for:
  - what
- id: buy-closed
  source: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  lines:
  - 280
  - 283
  has: revert PublicSaleClosed();
  says: the unsigned public buy reverts while the public sale date is unset
  for:
  - notes
- id: transfer-gate
  source: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  lines:
  - 421
  - 435
  has: if (!generalConfig.allowPublicTransfer) revert TransfersDisabled();
  says: a plain transfer reverts while public transfers are off
  for:
  - notes
- id: supplies
  call: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  fn: getSupplies()(uint256[])
  is:
  - 0
  - 0
  says: no token of either id has been minted
  for:
  - what
- id: buysigned
  call: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  fn: buyAuthorised(uint256,uint256,uint256,uint256,uint256,bytes)()
  args:
  - 0
  - 1
  - 0
  - 0
  - 2000000000
  - '0xf1dfd1c147f1b54c76ba646a566d369911c0d1a17c988f90c0bd5cf30bbe37fb35c385bfb8fda3d8020f71470e8085fe75d792f359ceef4d97f195efe4c457191c'
  from: '0xb9093bd7a5ee0a5fd60eccd6cc280880f412eba4'
  override:
    '0x6a3174d69b135c195c390036b4ba34e297eaab0d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x000000000000000000000000b9093bd7a5ee0a5fd60eccd6cc280880f412eba4'
  is: 0x
  says: with a test key in the stored slot, that key's signature buys token 0
  for:
  - what
- id: buyrejected
  call: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  fn: buyAuthorised(uint256,uint256,uint256,uint256,uint256,bytes)()
  args:
  - 0
  - 1
  - 0
  - 0
  - 2000000000
  - '0xf1dfd1c147f1b54c76ba646a566d369911c0d1a17c988f90c0bd5cf30bbe37fb35c385bfb8fda3d8020f71470e8085fe75d792f359ceef4d97f195efe4c457191c'
  from: '0xb9093bd7a5ee0a5fd60eccd6cc280880f412eba4'
  reverts_with: '0x1648fd01'
  says: the same valid signature from another key is refused as NotAuthorised
  for:
  - evidence-1
- id: recover-src
  source: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  lines:
  - 403
  - 406
  has: _transferContractManager(addresses.recoveryAddress);
  says: the recovery address can make itself the contract manager
  for:
  - evidence-2
- id: recovery-addr
  storage: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  slot: 15
  is: '0x4b26bdf68ac9abfb19f6146313428e7f8b6041f4'
  says: the recovery address at the block
  for:
  - evidence-2
- id: buyer
  source: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  line: 348
  has: _mint(msg.sender, _id, _amount, '0x');
  says: the caller who presents the signed purchase receives the tokens
  for:
  - whose
- id: holder
  source: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  line: 399
  has: super.safeTransferFrom(_from, _to, _tokenId, _amount, '0x');
  says: the signed transfer moves the holder's tokens
  for:
  - whose
- id: impl-slot
  storage: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: admin-slot
  storage: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: owner
  storage: '0x6a3174d69b135c195c390036b4ba34e297eaab0d'
  slot: 3
  is: '0x8fb9f0baefa3265167918af66142bbcd7ffa8099'
  says: the owner at the block is the collection owner, not a setter here
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6a3174d6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HyperMintERC1155_2_2_0: a PQ-17 migration notice, kept. buyAuthorised and transferAuthorised compare
    ECDSA.recover with the stored authorisation address at slot 17 (0xfe5e6a93…, a plain account with no code),
    and setAddresses is onlyContractManager, the manager 0xb4a8…0d6c being a live EOA (nonce 2,238), so the key
    can be replaced before its account takes real code. The card states admin as the contract manager because every
    restricted setter is onlyContractManager, and upgradeable no rests on the empty EIP-1967 slots. Both signed
    paths work with a test key placed in slot 17 while the real key is refused; buy reverts PublicSaleClosed and
    safeTransferFrom reverts TransfersDisabled, and nothing is minted (supplies [0,0]). No ERC-1271, no proxy, 0
    ETH. INFORMATIONAL, PQ-17. The refuter agreed with no objection.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: buyAuthorised and transferAuthorised compare ECDSA.recover with the stored authorisation address at slot 17, setAddresses is onlyContractManager and the manager is a live EOA, both signed paths work with a test key placed in slot 17, buy reverts PublicSaleClosed and safeTransferFrom TransfersDisabled, nothing is minted, and no ERC-1271 or proxy slot exists. The loss is only for the signer's account moving to real code, and the manager can replace the key first, which is the PQ-17 notice; the admin fact is the contract manager, backed by the manager check."
  claims: "205f99bbaf453e7dbce5f58b60c1445327c0b009213124e7f618cd7438c3c2d0"
related: []
---

## What happens

Buying and transferring need ECDSA signatures that recover the authorisation address kept in its settings. No token has been minted yet; the public sale date is unset and public transfers are off. If that account takes real code, both paths revert until the contract manager replaces it.

## Evidence

- [buyAuthorised and transferAuthorised](https://etherscan.io/address/0x6a3174d69b135c195c390036b4ba34e297eaab0d#code) revert unless ECDSA recovers the stored authorisation address.
- The [contract manager](https://etherscan.io/address/0xb4a8955a0e3e447f6e223db7d03a911e25280d6c) can replace that address with setAddresses, and the recovery account can take the manager role.

## Reviewer notes

### Mechanism

buyAuthorised (lines 245-274) hashes this contract, the caller, the amount, total price, cap, expiry and id and reverts NotAuthorised unless ECDSA.recover of that hash equals addresses.authorisationAddress (lines 267-271); _buy then mints to the caller. transferAuthorised (lines 371-400) makes the same check for a transfer (lines 393-397) before calling ERC1155.safeTransferFrom, which still requires the caller to be the holder or approved. OpenZeppelin's recover reverts when ecrecover returns nothing (ECDSA.sol lines 169-172), which is what EIP-8151 does when the signer's account has real code. setAddresses (lines 150-164, onlyContractManager) replaces the whole Addresses struct, the authorisation address included; the manager at the block is the account 0xb4a8955a0e3e447f6e223db7d03a911e25280d6c (2,238 transactions sent), and the recovery address 0x4b26bdf68ac9abfb19f6146313428e7f8b6041f4 can take that role through recoverContract (lines 403-406). The public sale date is 0, so buy() reverts (lines 280-283), and allowPublicTransfer is false, so a holder's plain transfer reverts (line 433); the manager can change both with setDates and setAllowPublicTransfer.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: neither signed function asks a contract for a signature; both compare the ECDSA result alone (lines 269-271, 395-397).
- Ruled out: a fixed gas amount: ECDSA.recover passes all gas to the precompile and the code fixes no amount for it.
- Ruled out: a break with nobody migrating: nothing here fails on activation day; only a signer whose account takes real code is refused.
- Ruled out: a closed signed path: allowBuy is on and the sale has no close date, so buyAuthorised is open; transferAuthorised has no gate beyond its expiry.
- Ruled out: an unset or dead key: the stored authorisation address 0xfe5e6a93e44ad07ad96b51e34ad8b11939f7cfb4 is set and holds no code.
- Ruled out: a dead manager: the manager 0xb4a8955a0e3e447f6e223db7d03a911e25280d6c has sent 2,238 transactions.
- Ruled out: a signed path that never completes: with a test key in the stored slot, that key's signature buys token 0 (buysigned); with the real stored key the same signature reverts NotAuthorised (buyrejected).
- Ruled out: an EIP-7702 delegation at the signer: EIP-8151 still recovers it, so only real code stops the check.
- Ruled out: a sender-gas-limits issue: the dossier lists no replay of a transaction of this address failing on its gas limit.
- Ruled out: the owner: 0x8fb9f0baefa3265167918af66142bbcd7ffa8099 has no setter here (the restricted functions are all onlyContractManager), so the admin stated is the contract manager.
- Ruled out: the copies: two other addresses run this code; their state was not read for this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
