---
id: contract-8a7ebc8f-rotate-signer-before-migrating
format: 2
title: XocietyFrontier mint signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints fail once the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  code: bytecode
  code_url: https://etherscan.io/address/0x8a7ebc8fb603c06834d04af223b89c38229b9a7c#code
  proxy_of: '0xb0b196690eacee3051fdd6ea552a75fa51a8ab16'
  copies: 2
  family: d6759620859ab31cd8cb25471988c419
  upgradeable: 'yes'
  admin: '0x861f4b725329358dca3e9cdc5e6a142649134f41'
value:
  usd: 144
  whose: operator
  basis: held
activity:
  txs_90d: 114
impact: liveness
action: Replace the mint signer with setSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: verify-load
  bytecode: '0xb0b196690eacee3051fdd6ea552a75fa51a8ab16'
  has: 5b6101a554604080516020601f8501819004810282018101
  says: the signature check routine (offset 0x30e7) loads the stored signer from slot 0x1a5
  for:
  - evidence-1
  - what
- id: verify-cmp
  bytecode: '0xb0b196690eacee3051fdd6ea552a75fa51a8ab16'
  has: 9201919091525061378992505050565b6001600160a01b031614
  says: the routine recovers the signer (ECDSA routine at 0x3789) and compares it with the stored signer (EQ)
  for:
  - evidence-1
  - justification
  - what
- id: reject
  bytecode: '0xb0b196690eacee3051fdd6ea552a75fa51a8ab16'
  has: 6125ba8188886130e7565b6125d757604051638baa579f60e01b815260040160405180910390fd5b
  says: a sale mint reverts with InvalidSignature() when the check fails; the same pattern sits at the two other
    mint functions
  for:
  - evidence-1
  - what
- id: precompile
  bytecode: '0xb0b196690eacee3051fdd6ea552a75fa51a8ab16'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the recovery is a static call to the precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0xb0b196690eacee3051fdd6ea552a75fa51a8ab16'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed hash carries the Ethereum Signed Message prefix
  for:
  - evidence-1
- id: no1271
  selector: '0xb0b196690eacee3051fdd6ea552a75fa51a8ab16'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - what
- id: signer
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: signer()(address)
  is: '0x291d10fa9b5d448507c4bf12de6a29b2648fd3e8'
  says: the stored mint signer is 0x291d…d3e8
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x291d10fa9b5d448507c4bf12de6a29b2648fd3e8'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signer-then
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: signer()(address)
  is: '0x291d10fa9b5d448507c4bf12de6a29b2648fd3e8'
  at: 17660460
  says: the same key was the signer when the 2023 mint ran
  for:
  - evidence-2
- id: mint-tx
  tx: '0x9d12efbb7432ea4beefc9274ae76e52ac9d1ad44fc3ae839a265f5d79f6300d7'
  to: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  ok: true
  says: a redlist mint with a signature succeeded in July 2023
  for:
  - evidence-2
- id: public-end
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: publicSaleEndTime()(uint256)
  is: 1706648400
  says: the public sale ended on 2024-01-30
  for:
  - what
- id: mintlist-end
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: mintlistSaleEndTime()(uint256)
  is: 1706626800
  says: the mintlist sale ended on 2024-01-30
  for:
  - what
- id: redlist-end
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: redlistSaleEndTime()(uint256)
  is: 1724900400
  says: the redlist sale ended on 2024-08-29
  for:
  - what
- id: closed
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  data: '0xa47b3d3200000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000017a8fe85365098e8442566ed3cf2cda6e64800f02b13e50171e5e06048590659200000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000a7830f61e39ab312e7aeb9741ba342b845551a450c06a0f97bb2ac98796110a632a1f6bd5e11b0fab74f3fe7e6324280190f12cfc2dda3768cdb069f70dc02ed050bf1cff744350985ab9595d6dc83c1f6b63170345240974510f34d53865766838157a691771bb56c3dce1617cd3172b4273ffaeba7f671146e30bdc44585bc3adc249b30596f9b12b36e254e96be223a1e8ebe6dea6be5d6cbb9ec59df4d48c22c51a5c540208eed08e17eb291b412d12924ff60c30827517edb304eeb6ae2b6a4151f922c4e8d3fa278ce819a89464df44392ee7af4211ee6a3f135f7f2c6dca80bd1601b00ff36fffb7d671b7165fe16fc4f44ea9534a0fa2bb437da578bbb2f45047c3c6667530d9841c895fda3007a44df90fd9da7227023417c472c57edaed8abc307d1beb2245670daba025cb5c13bc6e67bd86a71d7508bd6b76064400000000000000000000000000000000000000000000000000000000000000412d36bb0921bb47dd0f5b380a2da10ea69f5d5e475c6ddee781efdced86d97d222045e06fc8c070c0c865ee924361910183094447f47798f58e4ca138b4f843881b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000964796279346d30366b0000000000000000000000000000000000000000000000'
  from: '0x3ab62bafacbb8030cca852924b41ad3af7919a41'
  reverts_with: '0xf256b666'
  says: replaying the 2023 mint at the block reverts with NotSalePeriod()
  for:
  - what
- id: paused
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: paused()(bool)
  is: true
  says: the collection is paused
  for:
  - what
- id: pause-blocks
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: devMint(address,uint256)()
  args:
  - '0x861f4b725329358dca3e9cdc5e6a142649134f41'
  - 1
  from: '0x861f4b725329358dca3e9cdc5e6a142649134f41'
  reverts_with: 'Pausable: paused'
  says: while paused even the owner's direct mint reverts, so the pause also stops minting
  for:
  - what
- id: owner
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: owner()(address)
  is: '0x861f4b725329358dca3e9cdc5e6a142649134f41'
  says: the owner is 0x861f…4f41
  for:
  - notes
- id: owner-eoa
  code: '0x861f4b725329358dca3e9cdc5e6a142649134f41'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x861f4b725329358dca3e9cdc5e6a142649134f41'
  min: 115
  says: the owner has sent 115 transactions, so it is a live key
  for:
  - action
  - justification
  - what
- id: rotate-owner
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x861f4b725329358dca3e9cdc5e6a142649134f41'
  is: 0x
  says: setSigner from the owner succeeds
  for:
  - action
  - justification
  - what
- id: rotate-stranger
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: setSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSigner from anyone else reverts
  for:
  - action
- id: reopen-owner
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: setPublicSalePeriod(uint256,uint256)()
  args:
  - 1
  - 9999999999
  from: '0x861f4b725329358dca3e9cdc5e6a142649134f41'
  is: 0x
  says: the owner can set a new public sale window
  for:
  - what
- id: reopen-stranger
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: setPublicSalePeriod(uint256,uint256)()
  args:
  - 1
  - 9999999999
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can set a sale window
  for:
  - notes
- id: unpause-owner
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: unpause()()
  from: '0x861f4b725329358dca3e9cdc5e6a142649134f41'
  is: 0x
  says: the owner can lift the pause
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  is: 80000000000000000
  says: the collection holds 0.08 ETH
  for:
  - whose
- id: withdraw-owner
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: withdraw(address)()
  args:
  - '0x861f4b725329358dca3e9cdc5e6a142649134f41'
  from: '0x861f4b725329358dca3e9cdc5e6a142649134f41'
  is: 0x
  says: the owner can withdraw the balance to any address
  for:
  - whose
- id: withdraw-stranger
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: withdraw(address)()
  args:
  - '0x861f4b725329358dca3e9cdc5e6a142649134f41'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'nobody else can withdraw: the ETH is the operator''s sale proceeds'
  for:
  - whose
- id: supply
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: totalSupply()(uint256)
  is: 3974
  says: 3,974 tokens exist, so the address is in use
  for:
  - notes
- id: size
  call: '0x8a7ebc8fb603c06834d04af223b89c38229b9a7c'
  fn: collectionSize()(uint256)
  is: 3978
  says: the collection cap is 3,978, four above the supply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a7ebc8f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: XocietyFrontier (unverified, bytecode): three sale mints check one OpenZeppelin ECDSA routine against
    the signer in slot 0x1a5 (no code), no ERC-1271. Dormant: sales ended 2024 and paused; the live owner (115 txs)
    can reopen, unpause and replace the signer with setSigner. 0.08 ETH is the operator''s. Candidate. PQ-17, INFORMATIONAL.
    Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: XocietyFrontier (unverified, bytecode): three sale mints check one OpenZeppelin ECDSA routine against the signer in slot 0x1a5 (no code), no ERC-1271. Dormant: sales ended 2024 and paused; the live..."
  claims: "690b29ff0a1277765499a134c197825198954c1b2576c95efefb164c800690a6"
related: []
---

## What happens

This NFT collection's three sale mints need a signature from one stored signer key. All sales ended in 2024 and the collection is paused; its owner can reopen them and replace the key. If the signer's account takes real code, signed mints fail; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0xb0b196690eacee3051fdd6ea552a75fa51a8ab16#code) recovers each mint signature with ECDSA and reverts unless it matches the stored signer.
- [A July 2023 mint](https://etherscan.io/tx/0x9d12efbb7432ea4beefc9274ae76e52ac9d1ad44fc3ae839a265f5d79f6300d7) succeeded while the current signer key was set.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind an EIP-1967 proxy, read from the bytecode. The three sale mints (mintlistSaleMint 0x59973edd, redlistSaleMint 0xa47b3d32, publicSaleMint 0x5f4f759e) first revert NotSalePeriod() outside their window (slots 0x19f-0x1a4), then check list membership and per-season counters, then call a routine at 0x30e7 that hashes the message with the Ethereum Signed Message prefix, recovers it through precompile 1 with all gas (0x3c0d) and returns recovered == signer (slot 0x1a5); a false result reverts InvalidSignature() (0x8baa579f). A mapping at slot 0x1a7 marks used signature ids. Token minting and transfers also pass a whenNotPaused hook (0x2d36), so the pause stops minting too. setSigner, the sale-period setters, unpause, setCollectionSize, withdraw and upgradeTo are owner-only; the owner is a live EOA. Under EIP-8151 the recovery returns nothing once the signer account has real code, so every signed mint reverts until the owner sets a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector and compares the recovered address directly.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS STATICCALL at 0x3c0d).
- Ruled out: path closed for good: all sale windows ended in 2024 and the collection is paused, but the live owner can set new windows (setPublicSalePeriod and the two other period setters), unpause, raise collectionSize and replace the signer, so the path is dormant, not closed.
- Ruled out: a direct path without the signer: devMint is owner-only and is the owner's own mint, not a buyer path; it also reverts while paused.
- Ruled out: an unused address: 3,974 tokens exist here, and the study counts 114 transactions calling it in the 90 days to the block. The study counts one more address with this code; the dossier does not name it, so it is not reviewed here.
- Ruled out: a signature another party already holds: a buyer's mint signature has not been acted on until the buyer mints, and the signer can stop issuing them, so this is a notice, not a rated issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
