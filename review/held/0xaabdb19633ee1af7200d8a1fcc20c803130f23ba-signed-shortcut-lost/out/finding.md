---
id: listaoftv2-aabdb196-signed-shortcut-lost
format: 2
title: Lista holders lose permit when their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the gasless permit path; a direct approve still works,
  so nothing locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaabdb19633ee1af7200d8a1fcc20c803130f23ba'
  name: ListaOFTv2
  project: lista-dao
  code: verified
  code_url: https://etherscan.io/address/0x9a44a846dfe98b78ac1fd4060acea09079df743d#code
  proxy_of: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant spender allowances by calling approve directly once your account takes real code; permit no longer
  accepts your key.
evidence_level: source
checks:
- id: permit-path
  source: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 72
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit() recovers a signer from the signature (the function starts at line 56, the recovery at line 71)
  for:
  - evidence-1
  - justification
  - what
- id: permit-holder
  source: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the holder named in the call, or permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-precompile
  source: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 makes return nothing when the recovered account
    has real code
  for:
  - what
- id: approve
  source: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve() grants the same allowance from the caller directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  has: 1626ba7e
  absent: true
  says: the runtime code never handles the ERC-1271 contract-signature selector
  for:
  - notes
- id: pause-gate
  source: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  file: contracts/oft/v2/ListaOFTv2.sol
  lines:
  - 115
  - 123
  has: function pause() external onlyRole(PAUSER)
  says: pause() needs the PAUSER role and unpause() the MANAGER role
  for:
  - notes
- id: pause-reach
  source: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  file: contracts/oft/v2/ListaOFTv2.sol
  lines:
  - 136
  - 154
  has: whenNotPaused
  says: the pause guard sits on the bridge's burn and mint (lines 138 and 153), not on permit or approve
  for:
  - notes
- id: domain-init
  source: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol
  lines:
  - 63
  - 65
  has: _version = version;
  says: the domain's name and version are written only by the initializer
  for:
  - notes
- id: domain-build
  source: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol
  line: 80
  has: block.chainid, address(this)
  says: the domain separator is built from the name, version, chain id and this address
  for:
  - notes
- id: domain-version
  source: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 48
  has: __EIP712_init_unchained(name, "1");
  says: the permit domain's version is "1" and its name is the token name passed to the initializer
  for:
  - notes
- id: upgrade
  source: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  file: contracts/oft/v2/ListaOFTv2.sol
  line: 199
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: only the DEFAULT_ADMIN_ROLE can upgrade the implementation, the one way to change the permit path or its
    domain
  for:
  - notes
- id: token-name
  call: '0xaabdb19633ee1af7200d8a1fcc20c803130f23ba'
  fn: name()(string)
  is: Lista DAO
  says: the token's name at the block is "Lista DAO" (also the permit domain's name)
  for:
  - project
- id: decimals
  call: '0xaabdb19633ee1af7200d8a1fcc20c803130f23ba'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals, so the 5e17 raw supply is 0.5 LISTA
  for:
  - notes
- id: supply
  call: '0xaabdb19633ee1af7200d8a1fcc20c803130f23ba'
  fn: totalSupply()(uint256)
  is: 500000000000000000
  says: the token is live at the block with a 5e17 raw supply
  for:
  - notes
- id: not-paused
  call: '0xaabdb19633ee1af7200d8a1fcc20c803130f23ba'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: team-src
  source: '0x9a44a846dfe98b78ac1fd4060acea09079df743d'
  file: contracts/oft/v2/ListaOFTv2.sol
  line: 15
  has: Lista (LISTA)
  says: the verified source names the token Lista (LISTA), bridged from BNB Chain, whose issuer the token names
    on chain
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-aabdb196-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ListaOFTv2 proxy (verified source), the copy in use of the removed implementation 0x9a44a846
    and the family''s PQ-19 permit card: the live ListaOFTv2 proxy''s permit recovers the signer with ecrecover
    and requires it to equal the holder, so a holder whose account takes real code loses permit while a direct approve
    keeps working (an EIP-7702 delegation still recovers) — PQ-19, INFORMATIONAL (the row was LOW): the migration-notice
    shape. State checked on this address alone: name Lista DAO, symbol LISTA, 18 decimals, supply 5e17 raw (0.5
    LISTA), bridge not paused; permit is not gated by the bridge pause (the guard sits only on the burn/mint) and
    the EIP-712 domain (name, version 1, chain id, address) is written only by the initializer, with no setter.
    No ERC-1271 path exists (source shows the only recovery is permit''s ecrecover call; selector 0x1626ba7e is
    absent from the runtime code), so the card keeps the family shape with severity INFORMATIONAL, impact liveness,
    whose left empty (the contract holds nothing; the tool''s value is $0). Reader note: the row sat unheld (its
    addition was uncommitted, so neither a lane span nor the adders table allowed any claim, and submit refused);
    the author performed the missing take step exactly as review.rows take writes it, under reader-80 — the row''s
    adder and this workspace''s session — then ran the acceptance submit. Refuters: both agreed with no objections
    (the first on its own re-reads of the impl slot, the permit selector, the ERC-1271 absence, the bare-ecrecover
    permit and the direct approve; the second re-checking the tryRecover path, the require(signer == owner), the
    absent fallback, the direct approve and the proxy/impl verification); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via the ecrecover precompile and requires signer==holder (ERC20PermitUpgradeable.sol:71-72, ECDSAUpgradeable.sol:139); approve grants the allowance directly (141-145); PQ-19 fits."
  claims: "94ebf4b3e34619bf904e7139df74d0d21d44fbf1903fafb6836211313800118f"
related: []
---

## What happens

This bridged LISTA token lets holders grant spending rights with a signature (permit) or by calling approve directly. permit recovers the signer and requires it to equal the holder. A holder whose account takes real code loses permit (an EIP-7702 delegation still works); approve keeps working.

## Evidence

- permit() recovers the signer with ecrecover and requires it to equal the holder ([verified source](https://etherscan.io/address/0x9a44a846dfe98b78ac1fd4060acea09079df743d#code)).
- approve() grants the same allowance by a direct call, with no signature ([verified source](https://etherscan.io/address/0x9a44a846dfe98b78ac1fd4060acea09079df743d#code)).

## Reviewer notes

### Mechanism

permit() hashes the EIP-2612 structure with the domain built from the token name, version "1", the chain id and this address (EIP712Upgradeable line 80); the name and version are written only by the initializer (lines 63-65; ERC20PermitUpgradeable line 48) and have no setter. It recovers the signer with the ecrecover precompile (ECDSAUpgradeable line 139) and requires the recovered address to equal the holder named in the call (ERC20PermitUpgradeable line 72), then sets that holder's allowance. Under EIP-8151 the precompile returns nothing when the recovered account has real code, so the recovery gives address(0), the require fails, and permit reverts for a holder whose account has taken real code; an account with an EIP-7702 delegation still recovers. approve() sets the same allowance from the caller with no signature (ERC20Upgradeable lines 141-145). pause() needs the PAUSER role and unpause() the MANAGER role (ListaOFTv2 lines 115-123); the pause guard sits only on the bridge's burn and mint (lines 136-154), so permit and approve keep working while paused. Nobody can pause permit or change its domain short of an upgrade, which needs the DEFAULT_ADMIN_ROLE (ListaOFTv2 line 199).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the recovery goes straight to the ecrecover precompile (permit-path, ecrecover-precompile) and the ERC-1271 selector is absent from the runtime code (no1271).
- Ruled out: a pause that stops permit: the pause guard sits only on the bridge's burn and mint (pause-reach); permit and approve carry no guard (permit-path, approve).
- Ruled out: a way to change the signing domain after initialization: the name and version are written only by the initializer (domain-init, domain-build, domain-version) and no setter exists in the source.
- Ruled out: not in use: the proxy serves the live LISTA token here - name Lista DAO, 18 decimals, supply 5e17 raw (0.5 LISTA), bridge not paused at the block (token-name, decimals, supply, not-paused).
- Ruled out: another signed path beside permit: the only signature recovery in the verified source is permit's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
