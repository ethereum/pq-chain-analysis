---
id: contract-4be9308e-rotate-signer-before-migrating
format: 2
title: Swag Skulls stops minting if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the mint signer's account takes real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  code: bytecode
  code_url: https://etherscan.io/address/0x4be9308eadc0d02a67192a921b487d92b0d6ce95#code
  copies: 3
  family: ededb05f5767af04cdeb1d453d43ea00
  upgradeable: 'no'
  admin: '0x851af4af3c6b48f8d9b7fe935090d7923a3567eb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the minting signer with setMintingSigner before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  is: contract
  bytes: 10696
  says: the address runs 10,696 bytes of contract code at the block
  for:
  - evidence-1
- id: precompile
  bytecode: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  has: 6020604051602081039080840390855afa
  says: the runtime code makes its call-out with all remaining gas (GAS immediately before STATICCALL)
  for:
  - evidence-1
  - what
- id: mint-sel
  selector: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: mint(uint256,bytes)
  says: the contract has a mint(uint256,bytes) function
  for:
  - what
- id: setter-sel
  selector: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: setMintingSigner(address)
  says: the contract has a setMintingSigner(address) function
  for:
  - action
  - what
- id: nft
  call: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x80ac58cd'
  is: true
  says: the contract reports the ERC-721 token interface
  for:
  - what
- id: name
  call: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: name()(string)
  is: Swag Skulls
  says: the contract's name is Swag Skulls
  for:
  - what
- id: price
  storage: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  slot: '0x0b'
  is: '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  says: slot 11 holds the mint price, 0.1 ETH per token
  for:
  - what
- id: supply
  call: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: no-token
  call: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  reverts_with: '0xdf2d9b42'
  says: token 1 does not exist (OwnerQueryForNonExistentToken), so the sale has minted nothing
  for:
  - what
- id: maxsupply
  call: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: _maximumSupply()(uint256)
  is: 9999
  says: the supply cap is 9,999 tokens
  for:
  - what
- id: unlocked
  storage: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  slot: '0x0a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'slot 10 is clear: the supply cap is not locked and setMaximumSupply can still change it'
  for:
  - what
- id: signer
  storage: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  slot: '0x0d'
  is: '0x0000000000000000000000006a03ee7952884d15eb90ef5146b10275261a5f37'
  says: slot 13 holds the minting key 0x6a03...5f37 in its low 160 bits and the public-mint flag clear in bit 160
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x6a03ee7952884d15eb90ef5146b10275261a5f37'
  is: empty
  says: the minting key's account holds no code at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x6a03ee7952884d15eb90ef5146b10275261a5f37'
  is: 0
  says: the minting key's account has never sent a transaction
  for:
  - notes
- id: owner
  call: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: owner()(address)
  is: '0x851af4af3c6b48f8d9b7fe935090d7923a3567eb'
  says: the owner is 0x851a...67eb
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-owner
  call: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: setMintingSigner(address)
  args:
  - '0x2e8d9200d70ecdca2ec9eba2197bcc782ba17308'
  from: '0x2e8d9200d70ecdca2ec9eba2197bcc782ba17308'
  reverts_with: 'Ownable: caller is not the owner'
  says: setMintingSigner reverts for any caller but the owner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-mint
  call: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: ownerMint(address,uint256)
  args:
  - '0x2e8d9200d70ecdca2ec9eba2197bcc782ba17308'
  - 1
  from: '0x2e8d9200d70ecdca2ec9eba2197bcc782ba17308'
  reverts_with: 'Ownable: caller is not the owner'
  says: ownerMint reverts for any caller but the owner, so buyers have no unsigned mint
  for:
  - notes
- id: hash
  call: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: hashMessage(address)(bytes32)
  args:
  - '0x2e8d9200d70ecdca2ec9eba2197bcc782ba17308'
  is: '0x8d9cca66ecf5e8748499adcaec35c62e0f55f09b93425ee02dd3f0687a820cb8'
  says: the hash the signature is checked against is built from the caller's address
  for:
  - notes
- id: sig-required
  call: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: mint(uint256,bytes)()
  args:
  - 1
  - '0xfb8f9392e37e596ad0f4cd9c282eccafe0213886c67e0d769b93c2ef1780e8cf60384642b19b95a86e2685ecec3aed0a26c7c7e08c2c7b71d8cb034bbd8629e11c'
  from: '0x2e8d9200d70ecdca2ec9eba2197bcc782ba17308'
  reverts_with: Signature doesn't match
  override:
    '0x4be9308eadc0d02a67192a921b487d92b0d6ce95':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with the price set to zero so a read-only call can carry no ETH, a mint signed by a test key reverts while
    slot 13 keeps the stored key
  for:
  - evidence-2
  - what
- id: signer-compare
  call: '0x4be9308eadc0d02a67192a921b487d92b0d6ce95'
  fn: mint(uint256,bytes)()
  args:
  - 1
  - '0xfb8f9392e37e596ad0f4cd9c282eccafe0213886c67e0d769b93c2ef1780e8cf60384642b19b95a86e2685ecec3aed0a26c7c7e08c2c7b71d8cb034bbd8629e11c'
  from: '0x2e8d9200d70ecdca2ec9eba2197bcc782ba17308'
  is: 0x
  override:
    '0x4be9308eadc0d02a67192a921b487d92b0d6ce95':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000002e8d9200d70ecdca2ec9eba2197bcc782ba17308'
  says: the same call succeeds once slot 13 holds the test key, so the recovered address is compared with that slot
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4be9308e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Swag Skulls 0x4be9308e, unverified code read at the block: the mint recovers the signer with
    ecrecover (a GAS staticcall compared with slot 13) and only the owner can replace that key (setMintingSigner,
    owner-only, live EOA owner), so a key whose account takes real code stops the sale for everyone until it is
    replaced; no ERC-1271 path exists, and the mint is live (supply 0 of 9,999, cap unlocked, signer set, no pause,
    window or phase; a price-zeroed mint with slot 13 set succeeds). PQ-17 migration notice, INFORMATIONAL rather
    than the study''s LOW. The mint has never been used (supply 0 since deployment, no calls in 90 days, /bin/bash
    held) and is filed under the ''file everything we find'' rule. The refuter made all its attempts and agreed
    with no objection. The code is unverified, so the card is a candidate at bytecode evidence. Card checked with
    tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the mint recovers with ecrecover and compares it with a stored signer only the owner can replace, no ERC-1271 path exists, and a mint with the signer set succeeds at the block."
  claims: "e698000901f208db45d6896c3a5df49050df0e970c5c4dc0d5a0487379b26281"
related: []
---

## What happens

Swag Skulls sells NFTs: each mint costs 0.1 ETH and takes a signature from one stored key. It is open at the block: nothing minted, the 9,999 cap unlocked, the key set. If that key's account takes real code, no address comes back and mint reverts for everyone until the owner replaces the key.

## Evidence

- The [runtime code](https://etherscan.io/address/0x4be9308eadc0d02a67192a921b487d92b0d6ce95#code) gives the recovery call all remaining gas and keeps the address it returns.
- Run against the [contract](https://etherscan.io/address/0x4be9308eadc0d02a67192a921b487d92b0d6ce95#code), a mint signed by a test key reverts until the stored key is that test key.
- The [owner](https://etherscan.io/address/0x851af4af3c6b48f8d9b7fe935090d7923a3567eb) is the only caller setMintingSigner accepts.

## Reviewer notes

### Mechanism

mint(uint256,bytes) (selector 0xdb7fd408) reads the supply cap (slot 9, 9,999), the batch cap (slot 12, 10) and the price (slot 11, 0.1 ETH against msg.value), then builds a hash from the caller's address (hashMessage) and recovers the signer from the 65-byte signature, requiring the recovered address to equal the low 160 bits of slot 13. Bit 160 of slot 13 is the public-mint flag; while it is clear, a per-address mapping at slot 14 caps each caller at slot 12. setMintingSigner is onlyOwner (slot 8) and rewrites the low 160 bits of slot 13, keeping the flag. The recovery is a single STATICCALL to the precompile that forwards all gas, so the price change alone does not break it: an account with real code recovers no address and ECDSA.recover reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for the signer: a 65-byte ECDSA signature from an account with no code was accepted, which an ERC-1271 check on that account could not produce.
- Ruled out: A way for buyers to mint without the signature: ownerMint(address,uint256) reverts 'Ownable: caller is not the owner' for every other caller.
- Ruled out: The sale closed at the block: totalSupply() is 0 with ownerOf(1) reverting, _maximumSupply() is 9,999, slot 10 (locked) is 0 and slot 13 holds a key, so mint can run.
- Ruled out: A fixed gas amount at the recovery: the code passes GAS to the STATICCALL, so nothing here is a gas-limit card.
- Ruled out: The dossier's header counts 3 addresses on this code; only this address was read, and the other two are their own rows.
- Ruled out: The successful simulated mint set the price to zero, because a read-only call carries no ETH; the price guard itself was read separately (no override reverts 'Invalid payment amount').
- Ruled out: The address not being in use: it is a direct deployment with no proxy and no delegation, with its own owner and stored key, and its mint runs at the block, so it is not an implementation or a retired copy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
