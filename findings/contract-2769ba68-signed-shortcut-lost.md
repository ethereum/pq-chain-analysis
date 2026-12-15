---
id: contract-2769ba68-signed-shortcut-lost
format: 2
title: Bridge minter loses signed mints once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A minter whose account takes real code loses the signed bridge path; direct mint stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  code: bytecode
  code_url: https://etherscan.io/address/0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70#code
  copies: 4
  family: 480570bac7a9865c13ac06e0d4c6750e
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rotate the minter key with setMinter if the signed bridge path is still needed before that account takes
  real code.
evidence_level: bytecode
checks:
- id: sel-bridge
  selector: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: bridgeIn((uint256,uint256,address,uint8,bytes32,bytes32))
  says: the runtime code contains the bridgeIn selector 0x6c7644ec
  for:
  - evidence-1
  - justification
  - what
- id: sel-multi
  selector: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: multiBridgeIn((uint256,uint256,address,uint8,bytes32,bytes32)[])
  says: the runtime code contains the multiBridgeIn selector 0x68a64006
  for:
  - evidence-1
  - what
- id: sel-setminter
  selector: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: setMinter(address,bool)
  says: the runtime code contains the setMinter selector 0xcf456ae7
  for:
  - action
  - evidence-1
  - what
- id: sel-isminter
  selector: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: isMinter(address)
  says: the runtime code contains the isMinter selector 0xaa271e1a
  for:
  - notes
- id: sel-mint
  selector: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: mint(address,uint256)
  says: the runtime code contains the mint selector 0x40c10f19
  for:
  - justification
  - what
- id: sel-init
  selector: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: initialize(address,string,string)
  says: the runtime code contains the initialize selector 0x90657147
  for:
  - notes
- id: sel-upgrade
  selector: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: upgradeTo(address)
  says: the runtime code contains the upgradeTo selector 0x3659cfe6
  for:
  - notes
- id: sel-permit
  selector: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code contains the permit selector 0xd505accf
  for:
  - notes
- id: byte-typehash
  bytecode: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  has: 39f7c77556cfb78826ff08ca099ada39eb3abe6c87a55884952885b0196bd145
  says: the runtime code embeds the BridgeIn EIP-712 type hash
  for:
  - evidence-1
  - justification
  - what
- id: byte-deployer
  bytecode: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  has: 04d39e031f7ffab2bb95092b42e716028a5b692f
  says: the runtime code embeds the address 0x04d39e031f7ffab2bb95092b42e716028a5b692f
  for:
  - what
- id: storage-init
  storage: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  slot: '0x67'
  is: 0
  says: 'storage slot 0x67 is zero: the initializer is enabled, not disabled'
  for:
  - evidence-3
  - what
- id: call-owner
  call: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() at this address is the zero address
  for:
  - evidence-3
  - what
- id: call-name
  call: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: name()(string)
  is: ''
  says: name() at this address is empty
  for:
  - what
- id: call-symbol
  call: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: symbol()(string)
  is: ''
  says: symbol() at this address is empty
  for:
  - what
- id: call-decimals
  call: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: decimals()(uint8)
  is: 0
  says: decimals() at this address is zero
  for:
  - what
- id: call-supply
  call: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() at this address is zero
  for:
  - what
- id: call-init-ok
  call: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  data: '0x9065714700000000000000000000000004d39e031f7ffab2bb95092b42e716028a5b692f000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000006746573747573000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000025553000000000000000000000000000000000000000000000000000000000000'
  from: '0x04d39e031f7ffab2bb95092b42e716028a5b692f'
  is: 0x
  says: 0x04d39e03 can call initialize directly on this address at the block
  for:
  - evidence-3
  - what
- id: call-init-other
  call: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  data: '0x9065714700000000000000000000000004d39e031f7ffab2bb95092b42e716028a5b692f000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000006746573747573000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000025553000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xb9c78cdb'
  says: another caller reverts with 0xb9c78cdb while the owner is unset
  for:
  - evidence-3
  - what
- id: nonce-deployer
  nonce: '0x04d39e031f7ffab2bb95092b42e716028a5b692f'
  is: 2
  says: 0x04d39e03 is a live EOA with nonce 2 at the block
  for:
  - what
- id: call-init-owner
  call: '0x04d39e031f7ffab2bb95092b42e716028a5b692f'
  data: '0x90657147000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000006746573747573000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000025553000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x04d39e031f7ffab2bb95092b42e716028a5b692f':
      code: '0x366000600037600060003660006000732769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa705af11561006157638da5cb5b60e01b60005260206020600460006000732769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa705af1156100615760206020f35b60006000fd'
  is: '0x000000000000000000000000000000000000000000000000000000000000dead'
  says: with helper code at 0x04d39e03, initialize sets the owner to its first argument
  for:
  - what
- id: call-setminter-owner
  call: '0x04d39e031f7ffab2bb95092b42e716028a5b692f'
  data: '0x9065714700000000000000000000000004d39e031f7ffab2bb95092b42e716028a5b692f000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000006746573747573000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000025553000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x04d39e031f7ffab2bb95092b42e716028a5b692f':
      code: '0x366000600037600060003660006000732769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa705af1156100df5763cf456ae760e01b6000527f000000000000000000000000000000000000000000000000000000000000beef600452600160245260006000604460006000732769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa705af1156100df5763aa271e1a60e01b6000527f000000000000000000000000000000000000000000000000000000000000beef60045260206020602460006000732769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa705af1156100df5760206020f35b60006000fd'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: after initialize, the owner 0x04d39e03 can call setMinter and isMinter returns true
  for:
  - action
  - evidence-3
  - what
- id: call-setminter-nonowner
  call: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  data: '0xcf456ae7000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x30cd7471'
  says: setMinter from a non-owner reverts with 0x30cd7471
  for:
  - what
- id: call-bridge-revert
  call: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  data: '0x6c7644ec000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000001c7cd2f90256ccac8fb9cd2fc8c6f1335ce284eb3f46edb4961d35fb245bf491a72b266c8d263b69834cc766e5f0c4aa7163f5362dfd0c333ad8313e4e8cea0627'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: a valid ECDSA signature from 0xf39F... reverts with InvalidSignature while that address is not a minter
  for:
  - evidence-2
  - what
- id: call-bridge-mint
  call: '0x000000000000000000000000000000000000c0de'
  data: '0x6c7644ec000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000001c7cd2f90256ccac8fb9cd2fc8c6f1335ce284eb3f46edb4961d35fb245bf491a72b266c8d263b69834cc766e5f0c4aa7163f5362dfd0c333ad8313e4e8cea0627'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x366000600037600060003660006000732769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa705af115610085576370a0823160e01b6000527f000000000000000000000000000000000000000000000000000000000000dead60045260206020602460006000732769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa705af1156100855760206020f35b60006000fd'
    '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70':
      stateDiff:
        '0xe5bd6c14e3ab2ace4a314c8ee54348c450ac2d79754037f82011b9e14c116bf4': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: with the signer marked a minter by state override, bridgeIn mints 1,000 base units to 0x...dEaD
  for:
  - action
  - evidence-2
  - justification
  - what
- id: call-mint-nonminter
  call: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000005'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xf8d2906c'
  says: mint from an address without the minter role reverts with 0xf8d2906c
  for:
  - what
- id: call-mint-minter
  call: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000005'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70':
      stateDiff:
        '0xe5bd6c14e3ab2ace4a314c8ee54348c450ac2d79754037f82011b9e14c116bf4': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with the minter role set by override, the minter address can call mint directly
  for:
  - justification
  - what
- id: call-upgrade
  call: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: upgradeTo(address)
  args:
  - '0x0000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Function must be called through delegatecall
  says: 'upgradeTo reverts on a direct call: the upgrade path is delegatecall-gated'
  for:
  - notes
- id: proxy-impl
  storage: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  says: the proxy 0xe661493a names this address as its implementation
  for:
  - notes
- id: proxy-owner
  call: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  fn: owner()(address)
  is: '0x830Bfab6dDaB79F4aE6e845A2B30A28Bc5B8cda4'
  says: the proxy 0xe661493a has owner 0x830Bfab6dDaB79F4aE6e845A2B30A28Bc5B8cda4
  for:
  - notes
- id: proxy-supply
  call: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000
  says: the proxy 0xe661493a holds a total supply of 1,000 tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2769ba68-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: should be PQ-19 (signed-shortcut-lost), not PQ-17: the same minter key can call mint(address,uint256)
    directly (msg.sender in the minter mapping) and mint to any address without a signature, so the signed bridgeIn
    path has a direct twin (LESSONS #209/#855).; title and justification: the minter need not rotate keys to keep
    minting; only its signed/relayed bridgeIn path stops when its account takes real code, while mint(address,uint256)
    stays open to the minter key.; action: should say th (the card was edited after this answer)'
- who: reader-126, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The first refuter disproved the earlier removal: slot 0x67 is zero, which leaves the initializer
    enabled, and a live account can call initialize directly here, become owner and set a minter. I corrected the
    draft per its four objections: the row moves to signed-shortcut-lost (PQ-19) because mint(address,uint256) lets
    the same minter mint directly with no signature, so the signed bridge path is a shortcut rather than the only
    way; the title, justification, action and the third sentence now say the signed bridge path is what stops while
    direct mint stays open. The code has no verified source, so the card stays a candidate on bytecode evidence.
    A second refuter agreed on every part of the corrected card.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds on the bytecode: bridgeIn recovers with ecrecover and checks the minter role, direct mint stays open, and the initializer is enabled."
  claims: "eaca0b21151303723a5a9552f996b2a49b9d1254c9c16380f471d8041c007a6d"
related: []
---

## What happens

It mints when an ECDSA signature recovers to a stored minter; setMinter replaces minters. At this block it is uninitialized, its owner is unset, and 0x04d39e03 can initialize it. A minter whose account takes real code loses the signed bridge path, but mint(address,uint256) still mints directly.

## Evidence

- [Code](https://etherscan.io/address/0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70#code) has bridgeIn 0x6c7644ec, multiBridgeIn 0x68a64006, setMinter 0xcf456ae7 and the BridgeIn type hash.
- [Call](https://etherscan.io/address/0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70#code) a signed bridge instruction: InvalidSignature (0x8baa579f) unless its signer is a minter; then it mints tokens.
- [State](https://etherscan.io/address/0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70#code): slot 0x67 is 0, owner() is unset, initialize succeeds from 0x04d39e03, and setMinter then sets a minter.

## Reviewer notes

### Mechanism

The runtime code at 0x2769 has selectors bridgeIn 0x6c7644ec and multiBridgeIn 0x68a64006, setMinter 0xcf456ae7, isMinter 0xaa271e1a, initialize 0x90657147 and upgradeTo 0x3659cfe6. bridgeIn reads a BridgeInstruction (instructionId, value, to, v, r, s): for value > 0 it hashes BridgeIn(uint256 instructionId,address to,uint256 value) with the EIP-712 domain name testus (nameHash 0xd97fbb0d...), calls ecrecover (STATICCALL to 0x01), and checks the recovered address in the role mapping at slot 0x34; if set and the instruction is not yet fulfilled (slot 0x105), it marks it fulfilled and mints (totalSupply slot 0xcf, balance slot 0xd0); otherwise it reverts (0x1f2a2005 zero value, 0x8baa579f invalid signature, 0x71e968b8 duplicate). setMinter requires msg.sender == owner (slot 0) and writes the role mapping at slot 0x34. At the block owner is 0 and slot 0x67 is 0, so the initializer is enabled; initialize sets owner to its first argument through an owner setter whose guard accepts only 0x04d39e03 while owner is 0 (other callers revert 0xb9c78cdb), and sets name/symbol at 0xcc/0xcd and decimals 18. upgradeTo/upgradeToAndCall revert on a direct call ("Function must be called through delegatecall"); owner functions run directly. Under EIP-8151 ecrecover returns nothing for an account with real code, so a minter that moves to real code recovers to 0, isMinter(0) is false and bridgeIn reverts until the owner replaces the key.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: Not a locked implementation: slot 0x67 is 0 leaves the initializer enabled, and a direct call to initialize succeeds.
- Ruled out: Only upgradeTo and upgradeToAndCall are delegatecall-gated: a direct upgradeTo call reverts with "Function must be called through delegatecall"; initialize and setMinter run directly here.
- Ruled out: permit (0xd505accf) recovers the token holder's own address and compares it with the owner argument; that is the holder's own signature (a signed shortcut), not a stored key the owner replaces, so it is not this pattern.
- Ruled out: mint(address,uint256) (0x40c10f19) checks the same stored minter role on msg.sender: a minter that moves to real code can still call mint directly from its account, but its bridgeIn signatures are refused until the owner replaces the key.
- Ruled out: The proxy 0xe661493a2f94cca7f0a7c0566290f9c12e69bd52 runs this code too; it is another address with its own row.
- Ruled out: Not a stored-key-only path: mint(address,uint256) lets a minter mint directly with no signature, so the same act stays open by a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
