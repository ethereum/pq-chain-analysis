---
id: dvault-90dbcead-signed-shortcut-lost
format: 2
title: dVault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  name: dVault
  code: verified
  code_url: https://etherscan.io/address/0x90dbcead4673383935a0d1d07e0b67235d6bf348#code
  copies: 1
  upgradeable: 'no'
  admin: '0x96cf6b5dceda9933eb127f1116d80e335f0eb173'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: permit-body
  source: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  file: dVault.sol
  lines:
  - 757
  - 765
  has: function permit( address owner, address spender, uint256 amount, uint256 deadline, uint8 v, bytes32 r, bytes32
    s ) public virtual override
  says: permit takes the holder, spender, amount, deadline and an ECDSA signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  file: dVault.sol
  line: 773
  has: address signer = ecrecover(_hash, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  file: dVault.sol
  line: 774
  has: 'require(signer != address(0) && signer == owner, "ERC20Permit: Invalid signature");'
  says: the recovered address must equal the holder or the permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sets-allowance
  source: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  file: dVault.sol
  line: 777
  has: _approve(owner, spender, amount);
  says: permit sets the holder's allowance for the spender
  for:
  - what
- id: approve-override
  source: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  file: dVault.sol
  lines:
  - 1026
  - 1029
  has: _allowedValue[owner][spender] = value;
  says: the token's _approve override writes _allowedValue for the holder and spender
  for:
  - what
- id: allowance-body
  source: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  file: dVault.sol
  lines:
  - 1003
  - 1005
  has: return _allowedValue[ owner_ ][ spender ];
  says: allowance() reads the _allowedValue mapping that approve and permit write
  for:
  - what
- id: approve-fn
  selector: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  fn: approve(address,uint256)
  says: the deployed code has the direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  file: dVault.sol
  lines:
  - 1019
  - 1023
  has: function approve( address spender, uint256 value ) public override returns (bool) { _allowedValue[ msg.sender
    ][ spender ] = value;
  says: the token's derived approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-base
  source: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  file: dVault.sol
  lines:
  - 489
  - 492
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(msg.sender,
    spender, amount);
  says: the base ERC20 approve is overridden by the token's own approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: symbol
  call: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  fn: symbol()(string)
  is: dVault
  says: the token's symbol is dVault
  for:
  - what
- id: supply
  call: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  fn: totalSupply()(uint256)
  is: 5000000000000000
  says: the token has a supply at this address
  for:
  - evidence-3
  - what
- id: staking-contract
  call: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  fn: stakingContract()(address)
  is: '0xDf1fCeeF71cceBE5e8a7410f2ecA71A11c17BBb1'
  says: the token's staking contract, set by initialize
  for:
  - evidence-3
  - what
- id: staking-balance
  call: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  fn: balanceOf(address)(uint256)
  args:
  - '0xDf1fCeeF71cceBE5e8a7410f2ecA71A11c17BBb1'
  is: 5000000000000000
  says: the staking contract's balance equals the token's total supply
  for:
  - evidence-3
  - what
- id: initialized
  call: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  fn: initializer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: initialize has already been called and its caller is cleared
  for:
  - notes
- id: initialize-lock
  source: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  file: dVault.sol
  lines:
  - 897
  - 906
  has: require( msg.sender == initializer, "NA" );
  says: initialize requires msg.sender to equal the stored initializer
  for:
  - notes
- id: ctor-initializer
  source: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  file: dVault.sol
  lines:
  - 891
  - 895
  has: initializer = msg.sender;
  says: the constructor sets initializer to the deployer
  for:
  - notes
- id: no-proxy
  storage: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x90dbcead4673383935a0d1d07e0b67235d6bf348'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-90dbcead, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: dVault is an ERC-20 token with a 5e15 supply held by its staking contract at the block. A holder
    acts with an EIP-2612 permit, which recovers the signer with ecrecover and requires it to equal the holder named
    in the call, with no ERC-1271 path; a holder whose account takes real code loses permit, while the direct approve
    call (dVault''s own override, line 1019) still sets the allowance. Migration notice, PQ-19, INFORMATIONAL (the
    study''s LOW is replaced). The fix is a notice: use approve directly once the account takes real code. Corrections
    to the author''s draft: none; the refuter agreed without objection. Ruled out: not a proxy and the sole deployment
    of its code, initialized, supply exists, permit is open at the block, ecrecover gets all gas.'
- who: "reader-121"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires signer == owner (dVault.sol 773-774), no ERC-1271 selector is in the code, and dVault's own approve override (1019) sets the caller's allowance; supply is 5e15 at the staking contract."
  claims: "8fddbb64f7152976e366613c7833bf479e6e03cc7fb6b0182a882414b6713138"
related: []
---

## What happens

The dVault token lets a holder set a spender's allowance with an ECDSA-signed permit or a direct approve call; all of its supply sits at its staking contract. A holder whose account takes real code loses the permit path; an EIP-7702 delegation still recovers, and approve still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x90dbcead4673383935a0d1d07e0b67235d6bf348#code) recovers the permit signer with ecrecover and requires it to equal the holder; no ERC-1271 check exists.
- The [contract](https://etherscan.io/address/0x90dbcead4673383935a0d1d07e0b67235d6bf348#code) overrides approve at line 1019 to set the caller's own allowance directly, without a signature.
- The [token](https://etherscan.io/address/0x90dbcead4673383935a0d1d07e0b67235d6bf348#code) has a supply, all of it held by its staking contract.

## Reviewer notes

### Mechanism

dVault (dVault.sol, line 846) inherits ERC20Permit. permit (lines 757-778) builds the EIP-712 digest, calls ecrecover on line 773, requires signer != address(0) && signer == owner on line 774, increments the holder's nonce and calls _approve on line 777. dVault overrides _approve (lines 1026-1029) to write _allowedValue, the mapping allowance() reads. dVault also overrides approve (lines 1019-1023, the most derived body; the base ERC20.approve at lines 489-492 is overridden and calls the overridden _approve) to write _allowedValue[msg.sender][spender] = value. Under EIP-8151 ecrecover returns no address once the recovered account has real code, so permit reverts with 'ERC20Permit: Invalid signature'; an EIP-7702 delegation still recovers. Nothing in the code calls isValidSignature: neither ERC-1271 selector is in the bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the bytecode, and the only ecrecover in the source is permit's line 773.
- Ruled out: a fixed-gas recovery: permit calls ecrecover directly, Solidity forwards all gas to the precompile, and the dossier has no replay under EIP-8151 alone; this is not a gas finding.
- Ruled out: the two approve bodies: dVault's approve at lines 1019-1023 is the most derived override and runs; the base ERC20.approve at lines 489-492 is overridden, and both reach the overridden _approve that writes _allowedValue.
- Ruled out: an unused implementation or retired copy: the address is not a proxy, no other address runs its code (the study's runs table lists no proxy, clone or delegation runner), initializer is zero where the constructor sets it to the deployer and initialize requires it, so initialize has run and cannot run again; stakingContract is 0xDf1fCeeF71cceBE5e8a7410f2ecA71A11c17BBb1, the token has a totalSupply of 5e15 base units all held by that staking contract, and it is the sole deployment of its code.
- Ruled out: another signed function left out: the source has one ecrecover call (line 773); increaseAllowance and decreaseAllowance take no signature.
- Ruled out: a signature rechecked later after another party relied on it: permit is checked and used in the same call, so it is the signed-shortcut pattern and not a rated recheck.
- Ruled out: a direct path lost too: approve(address,uint256) is in the deployed code and writes the caller's own allowance at line 1020, so only the signed shortcut is lost.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
