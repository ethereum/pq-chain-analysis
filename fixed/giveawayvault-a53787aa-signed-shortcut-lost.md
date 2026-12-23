---
id: giveawayvault-a53787aa-signed-shortcut-lost
format: 2
title: Vault stops vouching for its owner's signatures if the owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; the owner can still act for the vault by direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa53787aa14cb0cc8bd4e149cba2249d4886323aa'
  name: GiveAwayVault
  code: verified
  code_url: https://etherscan.io/address/0xa53787aa14cb0cc8bd4e149cba2249d4886323aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3846b833d04a4fea133afdc899746f1ffd108b02'
value:
  usd: 277
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a fresh key, or repoint the exchange with updateOpenSeaData, before the owner's account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa53787aa14cb0cc8bd4e149cba2249d4886323aa'
  file: contracts/GiveAwayVault.sol
  lines:
  - 155
  - 161
  has: if (signer == owner()) {
  says: isValidSignature recovers the signature with ECDSA and returns the ERC-1271 magic value only for the owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xa53787aa14cb0cc8bd4e149cba2249d4886323aa'
  file: contracts/GiveAwayVault.sol
  lines:
  - 140
  - 143
  has: (bool _success,) = openSeaExchange.call(_calldata);
  says: the owner can make the vault call the marketplace address directly with any calldata
  for:
  - justification
- id: point
  source: '0xa53787aa14cb0cc8bd4e149cba2249d4886323aa'
  file: contracts/GiveAwayVault.sol
  lines:
  - 129
  - 134
  has: openSeaExchange = openSeaExchange_;
  says: the owner can set the marketplace address the vault calls
  for:
  - action
  - justification
- id: seaport
  ref: https://github.com/ProjectOpenSea/seaport/blob/ab3b5cb6e10580ea979d63983e409e679935c702/contracts/lib/OrderValidator.sol#L782-L783
  says: Seaport lets the offerer validate its own order without a signature
  for:
  - justification
- id: transfer
  source: '0xa53787aa14cb0cc8bd4e149cba2249d4886323aa'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 62
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand the vault to another key
  for:
  - action
- id: owner
  call: '0xa53787aa14cb0cc8bd4e149cba2249d4886323aa'
  fn: owner()(address)
  is: '0x3846b833d04a4fea133afdc899746f1ffd108b02'
  says: the owner at the block
  for:
  - action
- id: owner-eoa
  code: '0x3846b833d04a4fea133afdc899746f1ffd108b02'
  is: empty
  says: the owner's account has no code at the block, so it signs today
  for:
  - action
  - what
- id: closed
  call: '0xa53787aa14cb0cc8bd4e149cba2249d4886323aa'
  fn: closed()(bool)
  is: 'true'
  says: the vault is closed
  for:
  - what
- id: no-land
  call: '0x5cc5b05a8a13e3fbdb0bb9fccd98d38e50f90c38'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa53787aa14cb0cc8bd4e149cba2249d4886323aa'
  is: '0'
  says: the vault holds no land
  for:
  - what
- id: claim
  source: '0xa53787aa14cb0cc8bd4e149cba2249d4886323aa'
  file: contracts/GiveAwayVault.sol
  lines:
  - 117
  - 127
  has: uint256 amount = (address(this).balance * nftBalance) / totalSupply();
  says: once closed, holders of the pool token claim their share of the ETH as callers, with no signature
  for:
  - what
  - whose
- id: supply
  call: '0xa53787aa14cb0cc8bd4e149cba2249d4886323aa'
  fn: totalSupply()(uint256)
  is: '19'
  says: pool tokens that claim the ETH are still outstanding
  for:
  - whose
- id: sale-tx
  tx: '0x6126e3c3d163e19b109024d92048208e61837892a814e060adc99c2123fd0c57'
  to: '0x00000000000000adc04c56bf30ac9d3c0aaf14dc'
  ok: true
  says: a buyer's transaction to Seaport 1.5 succeeded
  for:
  - evidence-2
  - what
- id: sale-log
  logs: '0x5cc5b05a8a13e3fbdb0bb9fccd98d38e50f90c38'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000a53787aa14cb0cc8bd4e149cba2249d4886323aa'
  from: 18423343
  to: 18423343
  count: 1
  says: in that block one land left the vault
  for:
  - evidence-2
  - what
- id: osx-is-land
  call: '0xa53787aa14cb0cc8bd4e149cba2249d4886323aa'
  fn: openSeaExchange()(address)
  is: '0x5cc5b05a8a13e3fbdb0bb9fccd98d38e50f90c38'
  says: exchangeOpenSea currently calls the LAND contract, not a marketplace
  for:
  - action
- id: land-name
  call: '0x5cc5b05a8a13e3fbdb0bb9fccd98d38e50f90c38'
  fn: name()(string)
  is: Sandbox's LANDs
  says: that address is Sandbox's LAND token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a53787aa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: exchangeOpenSea now calls the Sandbox LAND contract (openSeaExchange = tokenContract),
    not OpenSea; the action should say to repoint it with updateOpenSeaData first, or simply to transfer ownership
    to a fresh key (or keep an EIP-7702 delegation) before the owner''s account takes real code (the card was edited
    after this answer)'
- who: reader-36, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A GiveAwayVault that accepts ECDSA signatures as its own (ERC-1271) only from its owner, who can
    still act for it by direct calls: moved to signed-shortcut-lost, INFORMATIONAL under PQ-19 (was LOW). Closed
    and holding no land; its 0.154 ETH is claimable unsigned by holders. Correction after the refuter: the stored
    exchange is the LAND contract, so the action now says to transfer ownership or repoint the exchange first, with
    the refuter''s checks.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (GiveAwayVault.sol:155-161) honours only owner()'s ECDSA signature; exchangeOpenSea/updateOpenSeaData (129-143, onlyOwner) keep the direct path; node reads match"
  claims: "2b937c6c2cedbf48b4a22c3840d54b5185a8d5def23aea44304c57d2f609fb2a"
related: []
---

## What happens

The vault accepts an ECDSA signature as its own (ERC-1271) only from its owner; it sold land on OpenSea this way. If the owner's account takes real code, the vault refuses its signatures; an EIP-7702 delegation still works. The vault is closed and holds no land; holders claim its ETH unsigned.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xa53787aa14cb0cc8bd4e149cba2249d4886323aa#code) recovers the signature with ECDSA and returns the ERC-1271 magic value only when the signer is the owner.
- [A 2023 sale](https://etherscan.io/tx/0x6126e3c3d163e19b109024d92048208e61837892a814e060adc99c2123fd0c57) moved one of the vault's lands to a buyer through OpenSea's Seaport.

## Reviewer notes

### Mechanism

isValidSignature (lines 155-161) recovers _hash with OpenZeppelin ECDSA and returns 0x1626ba7e only when the recovered address equals owner(). Marketplaces such as Seaport call it to accept orders in which the vault is the offerer; the 2023 sale went through Seaport 1.5 with the vault as seller. Under EIP-8151 an owner whose account has real code recovers to nothing, so the vault stops accepting the owner's signed orders. The direct path stays: exchangeOpenSea (lines 140-143, onlyOwner) makes the vault call openSeaExchange with any calldata, and updateOpenSeaData (lines 129-134, onlyOwner) sets that address. Seaport lets an offerer that calls it directly validate its order without a signature. At the block openSeaExchange points at the land contract, so the owner first points it back. The owner is an account without code (nonce 196). Ownable's transferOwnership (line 62) lets the owner hand the vault to a fresh key. closed is true: close() can run once, airdrop needs !closed, and claim() pays holders their share of the ETH by msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (OpenZeppelin ECDSA uses ecrecover with all gas), and no other party holds a signature that the vault checks later; the dossier lists no replays.
- Ruled out: funds at stake through the signature: the vault holds no land and no WETH at the block; its ETH leaves only through claim() and close(), neither of which reads a signature.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature compares only the recovered address with owner() (lines 155-161).
- Ruled out: the stored-key notice the row proposed: the owner keeps the same act by direct calls through exchangeOpenSea, so this is a lost signed shortcut, not a key that must rotate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
