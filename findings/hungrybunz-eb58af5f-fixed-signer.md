---
id: hungrybunz-eb58af5f-fixed-signer
format: 2
title: HungryBunz mints refuse the voucher key once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Users submit the voucher key's signatures and cannot make its account vouch; the key has no setter
  in the code.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  name: HungryBunz
  project: hungrybunz
  code: bytecode
  code_url: https://etherscan.io/address/0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494#code
  proxy_of: '0xe0ce5055f782e3f93f9e3e47e49901abbdd0e015'
  copies: 1
  upgradeable: 'yes'
  admin: '0x052f7aa028a8338bc2d93c39c36ffc634c961345'
value:
  usd: 87
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Install contract code through the proxy that accepts a replacement voucher key, before the current key's
  account takes real code.
evidence_level: bytecode
checks:
- id: key
  storage: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  slot: '0x14'
  is: '0x000000000000000000000000f658480075ba1158f12524409066ca495b54b0dd'
  says: the voucher-signer key the contract stores
  for:
  - what
- id: recover-other
  call: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  fn: matchAddresSigner(bytes32,bytes)(bool)
  args:
  - '0x00000000000000000000000000000000000000000000000000000000deadbeef'
  - '0x0cfdce1ed39e67e00c36b97ee65fd74977c83e860d11ef0439e72247065864e354aadb522f2810c125404ebef115820a6604c3ae55b93f93e50dd23b9ce73cbc1b'
  is: false
  says: a valid signature from a different key does not match the stored key
  for:
  - evidence-2
  - justification
  - what
- id: recover-key
  call: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  fn: matchAddresSigner(bytes32,bytes)(bool)
  args:
  - '0x00000000000000000000000000000000000000000000000000000000deadbeef'
  - '0x0cfdce1ed39e67e00c36b97ee65fd74977c83e860d11ef0439e72247065864e354aadb522f2810c125404ebef115820a6604c3ae55b93f93e50dd23b9ce73cbc1b'
  is: true
  override:
    '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000014': '0x0000000000000000000000002c8326ced8f7a5078b529d0a9c7ffae9b1b41b58'
  says: with the stored key replaced in a simulated call, that key's signature matches
  for:
  - evidence-2
  - what
- id: mintpath
  bytecode: '0xe0ce5055f782e3f93f9e3e47e49901abbdd0e015'
  has: '0x61375b8184612b3256'
  says: the mint's code jumps into the stored-key match routine
  for:
  - what
- id: saleoff
  call: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  fn: publicAccessMint(uint8,bytes,bytes8)
  args:
  - 1
  - '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000'
  reverts_with: Sale not live.
  says: the mint refuses to run while the sale is closed
  for:
  - evidence-1
  - what
- id: restartdeny
  call: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  fn: startSale()
  from: '0x6861d375afa2c9e5f7d82c176fb50ea70356740a'
  reverts_with: Cannot restart sale.
  says: the owner cannot restart the sale; the call refuses
  for:
  - evidence-1
  - what
- id: initdone
  call: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  fn: initHungryBunz(address[],uint256[])
  args:
  - []
  - []
  reverts_with: 'Initializable: contract is already initialized'
  says: the initializer refuses to run again
  for:
  - evidence-3
  - what
- id: nosetsigner
  selector: '0xe0ce5055f782e3f93f9e3e47e49901abbdd0e015'
  fn: setSigner(address)
  absent: true
  says: no function of that name exists to replace the key
  for:
  - what
- id: nostore20
  bytecode: '0xe0ce5055f782e3f93f9e3e47e49901abbdd0e015'
  has: '0x601455'
  absent: true
  says: nothing in the contract's code stores to the key's slot
  for:
  - evidence-3
  - justification
  - what
- id: no1271
  selector: '0xe0ce5055f782e3f93f9e3e47e49901abbdd0e015'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the check has no ERC-1271 path for accounts with code
  for:
  - notes
- id: keyeoa
  code: '0xf658480075ba1158f12524409066ca495b54b0dd'
  is: empty
  says: the voucher key's account holds no code today
  for:
  - evidence-3
  - what
- id: bypasssel
  selector: '0xe0ce5055f782e3f93f9e3e47e49901abbdd0e015'
  fn: bypassMintAuth()
  says: the owner can set a flag that skips the voucher check
  for:
  - what
- id: bypassdeny
  call: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  data: '0x60fcd6f8'
  reverts_with: Caller is not owner
  says: the flag's setter refuses non-owners
  for:
  - what
- id: bypassflag
  bytecode: '0xe0ce5055f782e3f93f9e3e47e49901abbdd0e015'
  has: '0x640100000000'
  says: the mint's code reads the flag byte the setter writes
  for:
  - what
- id: owner
  call: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  fn: owner()(address)
  is: '0x6861d375afa2c9e5f7d82c176fb50ea70356740a'
  says: the owner key that controls the sale settings
  for:
  - notes
- id: ownereoa
  code: '0x6861d375afa2c9e5f7d82c176fb50ea70356740a'
  is: empty
  says: the owner is an externally owned account that can act
  for:
  - notes
- id: impl
  storage: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e0ce5055f782e3f93f9e3e47e49901abbdd0e015'
  says: the implementation the proxy runs
  for:
  - action
- id: adminslot
  storage: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000052f7aa028a8338bc2d93c39c36ffc634c961345'
  says: the proxy's admin contract
  for:
  - action
- id: adminowner
  call: '0x052f7aa028a8338bc2d93c39c36ffc634c961345'
  fn: owner()(address)
  is: '0x6861d375afa2c9e5f7d82c176fb50ea70356740a'
  says: the same owner controls the proxy's admin and its upgrades
  for:
  - action
- id: ethout
  call: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  data: '0x9fae76fe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006861d375afa2c9e5f7d82c176fb50ea70356740a'
  from: '0x6861d375afa2c9e5f7d82c176fb50ea70356740a'
  is: ''
  says: the owner's withdrawal call succeeds
  for:
  - whose
- id: withdrawdeny
  call: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  data: '0x9fae76fe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006861d375afa2c9e5f7d82c176fb50ea70356740a'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Caller is not owner
  says: only the owner can withdraw the contract's ETH
  for:
  - whose
- id: nm
  call: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  fn: name()(string)
  is: HungryBunz
  says: the collection's name on chain
  for:
  - name
  - project
- id: sym
  call: '0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494'
  fn: symbol()(string)
  is: BUNZ
  says: the collection's symbol on chain
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb58af5f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A HungryBunz NFT mint proxy, unverified code judged from a decompilation and bytecode at the block
    with 22 checks: the paid public mint requires a voucher signature its code recovers and matches against the
    key stored in slot 20, proven by execution with a replaced key in a simulated call. PQ-17, INFORMATIONAL migration
    notice, impact liveness, whose operator (the contract''s about 0.048 ETH is withdrawable by the owner alone).
    unfixed: third-party per the PQ-17 rulings of 2026-12-19: the minter submits the voucher key''s signature and
    cannot make that key vouch, the key has no replace function and the initializer is spent, and the upgrade path
    through the proxy''s admin is named. The census''s restart claim corrected on the refuter''s side-observation
    and the author''s checks: the owner''s startSale reverts at the block because the sale''s ended byte is set,
    and even a season restart would check vouchers against the same stored key; whether startNewSeason can reopen
    the sale stays the card''s one open question.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The replaced-key execution, the restart refusal and the slot-20 write absence settle the card; the owner bypass and the sale closure are stated."
  claims: "3b9b96b632b4337983c5c87f0af3166efc860b37353232b6a064c68ca48bca47"
related: []
---

## What happens

The public mint needs a voucher signature that recovers to a key stored in the contract; it reverts 'Sale not live.', startSale will not restart it, and an owner flag can skip the check. The key has no replacement function. If the key's account takes real code, the mint refuses its vouchers.

## Evidence

- Executing the mint reverts 'Sale not live.' and the owner's startSale reverts 'Cannot restart sale.' — [the contract](https://etherscan.io/address/0xeb58af5f7a6e050e170bf0ebf0df21d2d713f494#code)
- With the stored key replaced in a simulated call, a signature from the replacement passes; the same signature fails against the real key — [the code](https://etherscan.io/address/0xe0ce5055f782e3f93f9e3e47e49901abbdd0e015#code)
- The stored key 0xf658480075ba1158f12524409066ca495b54b0dd holds no code today, nothing in the contract's code writes its slot, and the initializer refuses to run again — [the code](https://etherscan.io/address/0xe0ce5055f782e3f93f9e3e47e49901abbdd0e015#code)

## Reviewer notes

### Mechanism

The proxy (a TransparentUpgradeableProxy) delegates to 0xe0ce5055f782e3f93f9e3e47e49901abbdd0e015, 22,872 unverified bytes; its 77 entry points resolve in the public signature database (ERC721 plus PaymentSplitter, staking and gateway functions). publicAccessMint(uint8,bytes,bytes8) is payable. It first requires the sale flags (the top 64 bits of storage slot 13) to be non-zero, else it reverts 'Sale not live.'; they are all zero at the block. It then reads a bypass byte (bits 32-39 of slot 13, set by the owner's bypassMintAuth, currently 0) and, when it is 0, jumps into the routine the public matchAddresSigner(bytes32,bytes) exposes: that routine recovers the voucher with the ecrecover precompile and requires the recovered address to equal storage slot 20 (0xf658480075ba1158f12524409066ca495b54b0dd), else the mint reverts 'Unauthorized!'. With a throwaway key's valid signature the routine returns false; with slot 20 replaced by that key's address it returns true. It then applies the per-wallet cap and the price and mints. Nothing in the code stores to slot 20 (the PUSH1 0x14 SSTORE byte pattern is absent), the resolved entry points include no signer setter, and the initializer initHungryBunz refuses to run again. startSale (owner-only) would set the live byte but refuses 'Cannot restart sale.' while the ended byte (bits 8-15 of slot 13) is 1, as it is; startNewSeason (owner-only) refused the arguments tried. The owner's adminWithdrawal moves the ETH out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the voucher signer: the check recovers with the ecrecover precompile and compares addresses; the final isValidSignature selector is absent from the code.
- Ruled out: A second paid mint: the 77 entry points resolved from the dispatch table in the public signature database hold no other mint function; the paid one is publicAccessMint(uint8,bytes,bytes8).
- Ruled out: The key's account having migrated already: its code is empty at the block.
- Ruled out: The census's restart claim: the owner's startSale does not reopen the sale, it reverts 'Cannot restart sale.'; the sale's ended flag (a byte of storage slot 13) is set.

### Questions

- What arguments the owner's startNewSeason accepts: at the block it refused season 1 with the flag values tried, so whether the closed sale can be reopened without new code is not settled.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
