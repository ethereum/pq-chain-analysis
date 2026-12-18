# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Makers whose accounts take real code can no longer post orders here

Contract: BiLinkLoan 0xffd883e94f7a3700aaf81a411bd164ad27acc656
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xffd883e94f7a3700aaf81a411bd164ad27acc656#code)

Why this severity: Breaks only if a maker moves its own account to real code; nothing it already holds is affected.

What happens: A loan opens when one party signs and the other fills it; filling needs no signature from the filler. A maker whose account takes real code can no longer post an order; an EIP-7702 delegation still works. The contract is idle while its live owner can reopen it.

What the team can do: Tell makers that once an account takes real code it can no longer post orders here; taking counterparty orders and repaying keep working.

Evidence:
- [trade](https://etherscan.io/address/0xffd883e94f7a3700aaf81a411bd164ad27acc656#code) accepts an order only when ecrecover returns the counterparty named in it; the code has no ERC-1271 path.
- The same [contract](https://etherscan.io/address/0xffd883e94f7a3700aaf81a411bd164ad27acc656#code) requires the caller to be the other party, and a borrower repays by calling directly.

# Sentences of What happens

- what-1: A loan opens when one party signs and the other fills it; filling needs no signature from the filler.  (checks: order, taker-calls)
- what-2: A maker whose account takes real code can no longer post an order; an EIP-7702 delegation still works.  (checks: recovered, no-1271)
- what-3: The contract is idle while its live owner can reopen it.  (checks: owner-live, legacy-off)

# Other parts and their checks

- evidence-1: checks recovered, no-1271
- evidence-2: checks taker-calls, repay-direct
- justification: checks recovered, fills-from-ledger, repay-direct
- action: checks recovered, taker-calls
- pattern PQ-21, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] order: a maker signs an order over this contract, the token pair, the interest, the term and the expiry
    {"source": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "file": "BiLinkLoan.sol", "line": 309, "has": "bytes32 _hash= keccak256(abi.encodePacked(this, _arr1[0], _arr1[1], _arr2[1], _arr2[2], _arr2[3]));"}
    found: BiLinkLoan.sol lines 309-309: bytes32 _hash= keccak256(abi.encodePacked(this, _arr1[0], _arr1[1], _arr2[1], _arr2[2], _arr2[3]));
- [ok] recovered: the trade counts only when ecrecover returns the counterparty named in the call, the order's maker
    {"source": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "file": "BiLinkLoan.sol", "line": 311, "has": "require(ecrecover(_hash, _vMaker, _arr3[0], _arr3[1]) == (_borrowOrLend? _arr1[3] : _arr1[2]));"}
    found: BiLinkLoan.sol lines 311-311: require(ecrecover(_hash, _vMaker, _arr3[0], _arr3[1]) == (_borrowOrLend? _arr1[3] : _arr1[2]));
- [ok] taker-calls: the caller must be the party on the other side of the loan; the maker's side enters by its signature
    {"source": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "file": "BiLinkLoan.sol", "lines": [259, 265], "has": "require(msg.sender=="}
    found: BiLinkLoan.sol lines 259-265: if(_borrowOrLend) require(msg.sender== _arr1[2]); else require(msg.sender== _arr1[3]);
- [ok] fills-from-ledger: the trade moves both parties' balances in a linked balance contract
    {"source": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "file": "BiLinkLoan.sol", "lines": [281, 283], "has": "IBalance(contractBalance).modifyBalance("}
    found: BiLinkLoan.sol lines 281-283: IBalance(contractBalance).modifyBalance(_arr1[3], _arr1[1], _arr2[4], false); IBalance(contractBalance).modifyBalance(_a
- [ok] repay-direct: repayment takes no signature; the borrower calls the function itself
    {"source": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "file": "BiLinkLoan.sol", "line": 437, "has": "require(msg.sender == _borrower);"}
    found: BiLinkLoan.sol lines 437-437: require(msg.sender == _borrower);
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"selector": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-magic: the ERC-1271 magic value appears nowhere in the code
    {"bytecode": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "has": "0x1626ba7e", "absent": true}
    found: absent in 19,064 bytes
- [ok] code-in-place: the address runs its own 19,064-byte code at the block; not a proxy or a delegation
    {"code": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "is": "contract", "bytes": 19064}
    found: contract, 19,064 bytes
- [ok] legacy-off: the one switch that stops new trades is off at the block
    {"call": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "fn": "isLegacy()(bool)", "is": false}
    found: False
- [ok] owner-set: the account that can still set pledge ratios is the owner at the block
    {"call": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "fn": "owner()(address)", "is": "0xe4e3627034a97b75d899ee7525d446bf2d42ad66"}
    found: 0xe4e3627034a97b75d899ee7525d446bf2d42ad66
- [ok] owner-live: the owner account has sent transactions; it can still act
    {"nonce": "0xe4e3627034a97b75d899ee7525d446bf2d42ad66", "min": 1}
    found: 195
- [ok] ratio-guard: a trade also needs the owner's pledge ratio for its token pair to be above zero
    {"source": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "file": "BiLinkLoan.sol", "line": 257, "has": "tokenPledgeRatio[_arr1[0]][_arr1[1]]> 0"}
    found: BiLinkLoan.sol lines 257-257: require(isLegacy== false&& _arr2[4]<= _arr2[0]&& verifyInput( _arr1, _arr2, _borrowOrLend, _vMaker, _arr3)&& tokenPledge
- [ok] legacy-setter: the closure switch can only be set true; nothing sets it back
    {"source": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "file": "BiLinkLoan.sol", "lines": [233, 237], "has": "isLegacy= true;"}
    found: BiLinkLoan.sol lines 233-237: function setThisContractAsLegacy() public onlyOwner { isLegacy= true; }
- [ok] fills-counted: fills of one signed order are counted against the signer's total
    {"source": "0xffd883e94f7a3700aaf81a411bd164ad27acc656", "file": "BiLinkLoan.sol", "lines": [317, 319], "has": "account2Order2TradeAmount[_arr1[3]][_hash]"}
    found: BiLinkLoan.sol lines 317-319: require(account2Order2TradeAmount[_arr1[3]][_hash].add(_arr2[4])<= _arr2[0]); account2Order2TradeAmount[_arr1[3]][_hash]
