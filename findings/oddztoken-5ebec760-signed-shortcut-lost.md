---
id: oddztoken-5ebec760-signed-shortcut-lost
format: 2
title: OddzToken's permit stops for accounts that take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost when an account takes real code; a direct approve call stays open,
  so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  name: OddzToken
  code: verified
  code_url: https://etherscan.io/address/0x5ebec7605faffd53c130f71b1de37677452ad399#code
  copies: 3
  family: b8367896f613bd750cd97a584a2345c8
  upgradeable: 'no'
  admin: '0xe36b46aea38d1e9c7a4ceb698682bf46932782fe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  is: contract
  bytes: 5884
  says: the address runs 5,884 bytes of its own code at the block
  for:
  - notes
- id: name
  call: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  fn: name()(string)
  is: OddzToken
  says: name() at the block is OddzToken
  for:
  - name
- id: supply
  call: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000000000000000000000
  says: totalSupply at the block is 1e44 base units
  for:
  - evidence-3
  - what
- id: burn
  call: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: 100000000000000000000000000000000000000000000
  says: the burn address holds the whole supply, 1e44 base units
  for:
  - evidence-3
  - what
- id: owner-balance
  call: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe36b46aea38d1e9c7a4ceb698682bf46932782fe'
  is: 0
  says: the contract's owner holds none of the supply
  for:
  - what
- id: permit-fn
  selector: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - what
- id: approve-fn
  selector: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  fn: approve(address,uint256)
  says: the code has a direct approve(address,uint256)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-effect
  call: '0x000000000000000000000000000000000000beef'
  fn: probe(address,bytes,address,address)(uint256)
  args:
  - '0x5ebec7605faffd53c130f71b1de37677452ad399'
  - '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001be812395f7a91d783c8765b8c97b600034349073297922b0cf4c96fe777dc111a2af56124a37733a5f25a0e8062913f078fc800895164d3f64f730d882aaf65fa'
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x000000000000000000000000000000000000dead'
  is: 1000000
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c806359a1dead1461002d575b5f80fd5b61004061003b36600461019f565b610052565b60405190815260200160405180910390f35b5f80866001600160a01b0316868660405161006e92919061023c565b5f604051808303815f865af19150503d805f81146100a7576040519150601f19603f3d011682016040523d82523d5f602084013e6100ac565b606091505b50509050806100b9575f80fd5b604080516001600160a01b03868116602483015285811660448084019190915283518084039091018152606490920183526020820180516001600160e01b0316636eb1769f60e11b17905291515f928392908b1691610118919061024b565b5f60405180830381855afa9150503d805f8114610150576040519150601f19603f3d011682016040523d82523d5f602084013e610155565b606091505b509150915081610163575f80fd5b808060200190518101906101779190610277565b9998505050505050505050565b80356001600160a01b038116811461019a575f80fd5b919050565b5f805f805f608086880312156101b3575f80fd5b6101bc86610184565b9450602086013567ffffffffffffffff808211156101d8575f80fd5b818801915088601f8301126101eb575f80fd5b8135818111156101f9575f80fd5b89602082850101111561020a575f80fd5b60208301965080955050505061022260408701610184565b915061023060608701610184565b90509295509295909350565b818382375f9101908152919050565b5f82515f5b8181101561026a5760208186018101518583015201610250565b505f920191825250919050565b5f60208284031215610287575f80fd5b505191905056fea26469706673582212204ffa44104a8ca00b7f34981f7949a61f0aa969ac5689bd3f3a89964f2354176f64736f6c63430008180033'
  says: a valid signature by the holder sets the holder's allowance to the spender
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  call: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x000000000000000000000000000000000000dead'
  - 1000000
  - 2000000000
  - 27
  - '0xe812395f7a91d783c8765b8c97b600034349073297922b0cf4c96fe777dc111a'
  - '0x2af56124a37733a5f25a0e8062913f078fc800895164d3f64f730d882aaf65fa'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'a signature that recovers to another address is refused with ERC20Permit: invalid signature'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: permit-1271
  call: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '0x000000000000000000000000000000000000dead'
  - 1000000
  - 2000000000
  - 27
  - '0xe812395f7a91d783c8765b8c97b600034349073297922b0cf4c96fe777dc111a'
  - '0x2af56124a37733a5f25a0e8062913f078fc800895164d3f64f730d882aaf65fa'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit still reverts when the holder's address answers ERC-1271 with the magic value
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  has: 600060018686868660405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the only static call goes to address 0x01 with all remaining gas, not a fixed amount
  for:
  - action
  - evidence-1
  - what
- id: expired
  call: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x000000000000000000000000000000000000dead'
  - 1000000
  - 1000000000
  - 27
  - '0xe812395f7a91d783c8765b8c97b600034349073297922b0cf4c96fe777dc111a'
  - '0x2af56124a37733a5f25a0e8062913f078fc800895164d3f64f730d882aaf65fa'
  reverts_with: 'ERC20Permit: expired deadline'
  says: 'a deadline before the block is refused with ERC20Permit: expired deadline'
  for:
  - notes
- id: no-pause
  selector: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: approve-direct
  call: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: true
  says: a holder sets an allowance by calling approve directly
  for:
  - action
  - evidence-2
  - justification
- id: no-proxy
  storage: '0x5ebec7605faffd53c130f71b1de37677452ad399'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5ebec760, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OddzToken (unverified, bytecode evidence): permit recovers with ecrecover and compares with the
    owner named in the call, forwards all gas, and has no ERC-1271 path; a direct approve stays open. A holder loses
    only the signed approval, and only by moving its own account to real code: re-rated LOW to INFORMATIONAL (migration
    notice, PQ-19), a candidate on bytecode. Live at the block (a valid signature is accepted, nonce 0). The whole
    supply sits at the burn address, so no user holds it today; the card says so and whose is empty. Refuter agreed;
    no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: 0xd505accf is EIP-2612 permit, ecrecover compared with the owner argument, STATICCALL to 0x01 with GAS, no 1271; live at the block (valid signature accepted, nonce 0); approve open"
  claims: "83c747c273f3decbbbf9488f7ed3c4b84c5b949c961ef390a1d74010f9ec1acf"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the live permit with its owner-bound refusal, the ERC-1271 stub override that changes nothing, both absent selectors and the direct approve are all checked"
  claims: "dcb5a0e405ae5d267d29740a97965c5ffc80f282076e61b43785aefb8e02317b"
related: []
---

## What happens

OddzToken's permit approves a spender on the holder's ECDSA signature, beside a direct approve call. An account that takes real code loses the signed way; an EIP-7702 delegation keeps working. The path is live at this block, but the whole supply sits at the burn address; no user holds ODDZ.

## Evidence

- [permit](https://etherscan.io/address/0x5ebec7605faffd53c130f71b1de37677452ad399#code) recovers the signer with ECDSA and reverts unless it is the named holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x5ebec7605faffd53c130f71b1de37677452ad399#code) sets the caller's own allowance with no signature.
- The [burn address](https://etherscan.io/address/0x000000000000000000000000000000000000dEaD) holds the whole supply: totalSupply and its balance are equal at this block.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf, dispatcher entry 0x038a) checks the deadline, builds the EIP-712 digest from the holder named in the call, the spender, the value, the holder's stored nonce and the deadline, and recovers the signer with the only STATICCALL in the code: address 0x01, all remaining gas forwarded. It reverts 'ERC20Permit: invalid signature' unless the recovered address is that holder, then increments the nonce and writes the allowance; a probe that calls permit and then allowance reads the value back. approve (0x095ea7b3) writes the caller's own allowance with no signature. Neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code, so a holder with real code is never asked. Nothing pauses permit or gates it on the caller, so the path is live at the block. The whole supply is at 0x000000000000000000000000000000000000dEaD.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed amount of gas on the recovery: the only call to the precompile forwards GAS, and a valid signature succeeds at the block.
- Ruled out: an ERC-1271 path for a holder with real code: neither selector is in the code, and permit still reverts when the holder's address answers 0x1626ba7e.
- Ruled out: a pause or an owner gate: the code has no pause or paused function, and the permit call runs from a contract that is not the owner.
- Ruled out: another signed entry point: the 18 functions the dispatcher routes hold one ecrecover; permit is the only one whose calldata carries v, r and s.
- Ruled out: a user holding ODDZ: totalSupply equals the burn address's balance, and the contract's owner holds none.
- Ruled out: an unused implementation or a proxy: this address runs its own 5,884 bytes of code and is not a proxy, so the card is about it alone; the 2 other addresses that run this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
