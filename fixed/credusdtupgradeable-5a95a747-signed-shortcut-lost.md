---
id: credusdtupgradeable-5a95a747-signed-shortcut-lost
format: 2
title: CREDUSDT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a95a74728eecc9b6f163eadcc7858f1ee7034c9'
  name: CREDUSDTUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x9a4aa0a86b4f3611739a2a977326435329895214#code
  proxy_of: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  copies: 2
  family: 43b8e2dc56f982e5dc2d4dc6f8985985
  upgradeable: 'yes'
  admin: '0x889adbb8a4271eed18bc5eaef8e9f832c4e071d9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell CREDUSDT holders whose accounts will take real code to set allowances with approve; permit stops working.
evidence_level: source
checks:
- id: name
  source: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  file: CREDUSDTUpgradeable.sol
  line: 3846
  has: __ERC20_init("CREDUSDT", "CREDUSDT");
  says: the token is named CREDUSDT
  for:
  - what
- id: recover
  source: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  file: CREDUSDTUpgradeable.sol
  line: 2146
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  file: CREDUSDTUpgradeable.sol
  line: 2147
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  file: CREDUSDTUpgradeable.sol
  line: 2149
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  file: CREDUSDTUpgradeable.sol
  line: 1711
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the precompile with all remaining gas, no fixed amount
  for:
  - what
- id: approve
  source: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  file: CREDUSDTUpgradeable.sol
  lines:
  - 712
  - 714
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve2
  source: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  file: CREDUSDTUpgradeable.sol
  line: 3814
  has: ERC20PermitUpgradeable,
  says: CREDUSDTUpgradeable inherits OpenZeppelin's ERC20PermitUpgradeable for permit and approve
  for:
  - evidence-2
- id: uups
  source: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  file: CREDUSDTUpgradeable.sol
  line: 3953
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: only the owner can upgrade the code the proxy runs
  for:
  - evidence-3
- id: locked
  source: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  file: CREDUSDTUpgradeable.sol
  lines:
  - 3839
  - 3840
  has: constructor() { _disableInitializers();
  says: the implementation locks its own initializers at deployment
  for:
  - notes
- id: owner
  call: '0x5a95a74728eecc9b6f163eadcc7858f1ee7034c9'
  fn: owner()(address)
  args: []
  is: '0x889adbb8a4271eed18bc5eaef8e9f832c4e071d9'
  says: the owner, who alone can upgrade and mint, is the contract 0x889a...71d9
  for:
  - evidence-3
- id: ownercode
  code: '0x889adbb8a4271eed18bc5eaef8e9f832c4e071d9'
  is: contract
  says: the owner is a contract
  for:
  - evidence-3
- id: supply
  call: '0x5a95a74728eecc9b6f163eadcc7858f1ee7034c9'
  fn: totalSupply()(uint256)
  args: []
  is: '5000000000000000000000000000'
  says: 5,000,000,000 tokens exist
  for:
  - evidence-3
  - what
- id: ownerbal
  call: '0x5a95a74728eecc9b6f163eadcc7858f1ee7034c9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4400a22757597377c792c07cda162bd050107ff0'
  is: '5000000000000000000000000000'
  says: one account, 0x4400...7ff0, holds the whole supply
  for:
  - evidence-3
  - what
- id: permitsel
  selector: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has permit
  for:
  - evidence-1
- id: no1271sel
  selector: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code that runs never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271bytes
  bytecode: '0x9a4aa0a86b4f3611739a2a977326435329895214'
  has: 0b135d3f
  absent: true
  says: nor through the shifted form of the ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5a95a747, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-119, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the CREDUSDT proxy''s permit recovers the
    holder with ECDSA only; approve and increaseAllowance stay open. Live; only the owner, contract 0x889a...71d9,
    can upgrade. Reader correction after the card check: the card called 0x4400...7ff0 the master named at initialization,
    which no read showed; it now says only that this one account holds all 5,000,000,000 tokens. The refuter agreed;
    the card check accepted the corrected card.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (lines 2146-2147, no 1271 selector), approve/increaseAllowance set the caller's allowance (712-716, 753-757); supply and holder read ok"
  claims: "8f6e8d8c61e83742146b9b8b48a704e3d35c7403d74e8caa1633dd15ed10d5cb"
related: []
---

## What happens

The CREDUSDT token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. One account holds all 5,000,000,000 tokens.

## Evidence

- [permit](https://eth.blockscout.com/address/0x9a4aa0a86b4f3611739a2a977326435329895214?tab=contract) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://eth.blockscout.com/address/0x9a4aa0a86b4f3611739a2a977326435329895214?tab=contract) sets the caller's own allowance directly, with no signature.
- [The token](https://eth.blockscout.com/address/0x5a95a74728eecc9b6f163eadcc7858f1ee7034c9) is an upgradeable proxy whose owner is a contract; one account holds all 5,000,000,000 tokens.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy that runs CREDUSDTUpgradeable. permit (lines 2131-2150) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA (ecrecover with all remaining gas, line 1711), reverts unless it equals the owner argument, and sets that holder's allowance. There is no ERC-1271 branch. approve (712-716) and increaseAllowance (753-757) set the caller's own allowance with no signature. No pause, flag, window or cap guards permit: the path is live at the block. Only the owner can upgrade the code (_authorizeUpgrade onlyOwner, line 3953); at the block the owner is a contract, 0x889a...71d9. One account, 0x4400...7ff0, holds the whole supply of 5,000,000,000 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (lines 2131-2150), and the code that runs holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a failure with nobody migrating: ecrecover gets all remaining gas (line 1711), no fixed gas amount.
- Ruled out: implementation code unused at this address: this proxy holds a minted supply of 5,000,000,000 tokens; the implementation 0x9a4a... locks its own initializers in its constructor (line 3840).
- Ruled out: a second signed path: permit is the only recovery in the source; mint, setUSDTAddress, withdrawToken and armCodes are owner-only, and codesValidated is read by no function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
