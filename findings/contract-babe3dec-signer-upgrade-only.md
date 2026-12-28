---
id: contract-babe3dec-signer-upgrade-only
format: 2
title: Innocent Cats allowlist mint would stop if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbabe3dec32fa870b4125b9cad1cea498dcb116c9'
  code: bytecode
  code_url: https://etherscan.io/address/0xbabe3dec32fa870b4125b9cad1cea498dcb116c9#code
  proxy_of: '0xf1c60d2ee2a6ee610a7b2b0771beb247526a08cf'
  copies: 2
  family: 840c25eb69ee2139cb1af5be96c272cc
  upgradeable: 'yes'
  admin: '0x571c746a19a1f5006ddd41207af3a805ca3e80ca'
value:
  usd: 1144
  whose: operator
  basis: held
activity:
  txs_90d: 32
impact: liveness
unfixed: third-party
action: Replace the signer in an upgrade before its account takes real code, if the allowlist mint is ever reopened.
evidence_level: bytecode
checks:
- id: whose-money
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xbabe3dec32fa870b4125b9cad1cea498dcb116c9"]
  is: "633900000000007700"
  says: "the collection holds 0.63 ETH: what minters paid it"
  for: [whose]
- id: name
  call: '0xbabe3dec32fa870b4125b9cad1cea498dcb116c9'
  fn: name()(string)
  is: INNOCENT CATS
  says: the collection's name
  for:
  - what
- id: signer
  call: '0xbabe3dec32fa870b4125b9cad1cea498dcb116c9'
  fn: signerAddress()(address)
  is: '0x1c2bfa53ae78433a443e6aaf460a066d14b2e730'
  says: the signer stored in the contract
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x1c2bfa53ae78433a443e6aaf460a066d14b2e730'
  is: empty
  says: the stored signer is an account without code
  for:
  - evidence-1
  - justification
  - what
- id: sigstr
  bytecode: '0xf1c60d2ee2a6ee610a7b2b0771beb247526a08cf'
  has: 6d696e743a496e76616c6964207369676e6172757265
  says: the implementation holds the revert text of the signed mint ('mint:Invalid signarure', as the contract spells
    it)
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xf1c60d2ee2a6ee610a7b2b0771beb247526a08cf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: phaserevert
  call: '0xbabe3dec32fa870b4125b9cad1cea498dcb116c9'
  data: '0x74143cbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Allowlist phase is not active
  says: the signed allowlist mint reverts at the phase check
  for:
  - evidence-2
  - what
- id: supply
  call: '0xbabe3dec32fa870b4125b9cad1cea498dcb116c9'
  fn: totalSupply()(uint256)
  is: 9025
  says: 9,025 tokens exist
  for:
  - evidence-2
  - justification
  - what
- id: maxsupply
  call: '0xbabe3dec32fa870b4125b9cad1cea498dcb116c9'
  fn: MAX_SUPPLY()(uint256)
  is: 9025
  says: the maximum supply is 9,025
  for:
  - evidence-2
  - justification
  - what
- id: supplyold
  call: '0xbabe3dec32fa870b4125b9cad1cea498dcb116c9'
  fn: totalSupply()(uint256)
  at: 14100000
  is: 9025
  says: the supply was already 9,025 in block 14,100,000
  for:
  - notes
- id: adminslot
  storage: '0xbabe3dec32fa870b4125b9cad1cea498dcb116c9'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x571c746a19a1f5006ddd41207af3a805ca3e80ca'
  says: the proxy's admin is 0x571c..80ca
  for:
  - action
  - evidence-3
- id: proxydispatch
  source: '0xbabe3dec32fa870b4125b9cad1cea498dcb116c9'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 91
  - 92
  has: function upgradeTo(address newImplementation) external ifAdmin { _upgradeToAndCall(newImplementation, bytes(""),
    false);
  says: the admin can upgrade the proxy's implementation
  for:
  - action
  - evidence-3
- id: adminupgrade
  selector: '0x571c746a19a1f5006ddd41207af3a805ca3e80ca'
  fn: upgrade(address,address)
  says: the admin contract has an upgrade function
  for:
  - action
  - evidence-3
- id: adminowner
  call: '0x571c746a19a1f5006ddd41207af3a805ca3e80ca'
  fn: owner()(address)
  is: '0xcbd85865d39c7bcb6a67a436a5e4e7127479657a'
  says: the owner of the proxy admin
  for:
  - action
  - evidence-3
  - justification
- id: adminownercode
  code: '0xcbd85865d39c7bcb6a67a436a5e4e7127479657a'
  is: empty
  says: the proxy admin's owner is an account without code
  for:
  - action
  - evidence-3
- id: "who-sends"
  tx: "0xe8f5054cf296d4a07aac3f257ccc30149c2da9af26f76a8aba84c363f6bb2178"
  to: "0xbabe3dec32fa870b4125b9cad1cea498dcb116c9"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbabe3dec32fa870b4125b9cad1cea498dcb116c9'
  is: '633900000000007700'
  says: the proxy holds 0.6339 ETH, the sale proceeds of the sold-out collection
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-babe3dec, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Innocent Cats allowlist mint would stop if its signer takes real code. Innocent Cats, an NFT collection,
    mints from its allowlist only with a signature from a signer stored in the contract. All 9,025 tokens are minted,
    so that mint reverts today. A signer that moves to real code stops counting; an EIP-7702 delegation keeps working.
    Filed INFORMATIONAL PQ-17 (signer-upgrade-only), impact liveness, whose None. Refuter: agree. Moved to PQ-17
    (signer-upgrade-only).'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer stored in slot, only ecrecover path, no 1271, sold-out mint reverts, admin upgrade path; all checks ok"
  claims: "557eb9394c1c85b8126f71bccd46a19ae31105f8831044a3e89892f07c19d0e0"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlist mint 0x74143cbd compares ecrecover to signer stored in slot 0x10b (bytecode), no setter; supply 9025 = MAX_SUPPLY so mint reverts; proxy admin owner EOA can upgrade; signer no code; buyers lose, unfixed third-party"
  claims: "f83750240b893f821186fa28a416c8151c5a2ec992f33d10bd90c7f7545e8440"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlist mint 0x74143cbd compares ecrecover to signer stored in slot 0x10b (bytecode), no setter; supply 9025 = MAX_SUPPLY so mint reverts; proxy admin owner EOA can upgrade; signer no code; buyers lose, unfixed third-party"
  claims: "6dc7beac9d2dbb251a4b55a02ca332df966c1191ff96927d240f2220142f6446"
related: []
---

## What happens

Innocent Cats, an NFT collection, mints from its allowlist only with a signature from a signer stored in the contract. All 9,025 tokens are minted, so that mint reverts today. A signer that moves to real code stops counting. Allowlisted buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- The [implementation](https://etherscan.io/address/0xf1c60d2ee2a6ee610a7b2b0771beb247526a08cf#code) holds the revert text for a bad mint signature; the stored [signer](https://etherscan.io/address/0x1c2bfa53ae78433a443e6aaf460a066d14b2e730) has no code.
- [Supply](https://etherscan.io/address/0xbabe3dec32fa870b4125b9cad1cea498dcb116c9) equals the maximum, 9,025; the allowlist mint reverts with 'Allowlist phase is not active'.
- The [proxy admin](https://etherscan.io/address/0x571c746a19a1f5006ddd41207af3a805ca3e80ca)'s owner, an account without code, can upgrade the contract.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, admin 0x571c..80ca) runs unverified implementation 0xf1c6..08cf, read from its bytecode. The allowlist mint (selector 0x74143cbd, arguments quantity, v, r, s) requires currentPhase() == 1, then recovers an eth-signed hash of the caller with ecrecover (the only STATICCALL, all gas forwarded) and reverts 'mint:Invalid signarure' (sic) unless it equals the address in bits 16-175 of slot 0x10b. Writes to that slot are in the initializer (offset 2), setMode (offset 1) and setPhase (offset 0): no setter replaces the signer; setMinter writes slot 0x10c, a different value. Only an upgrade by the proxy admin (ProxyAdmin 0x571c..80ca, owner EOA 0xcbd8..657a) can replace it. currentPhase() returns 3 once the minted count (slot 0xc9) equals MAX_SUPPLY (slot 0x108, written only by the initializer): supply is 9,025 of 9,025, so the signed mint reverts. The last recoveries of the signer were in blocks 14,084,934 to 14,088,337 (1,913 calls, January 2022), when the collection sold out. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation lacks the isValidSignature selector and has one STATICCALL, the ecrecover precompile.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: a direct path for the signer's act: the signed call mints to the caller; no direct call stands for the signature.
- Ruled out: implementation only: this address is the initialized proxy with supply 9,025 and 32 calls in the last 90 days (the latest are setApprovalForAll).
- Ruled out: other copy: one more address runs the same implementation; not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: whose filled in: mint proceeds.
