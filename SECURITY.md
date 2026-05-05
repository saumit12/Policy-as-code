# Security Policy

## Reporting Security Issues

If you discover a security vulnerability in this repository, **do not** open a public issue. Instead, please report it responsibly by contacting the maintainers directly.

### How to Report

1. Email the repository maintainers with:
   - Description of the vulnerability
   - Steps to reproduce (if applicable)
   - Potential impact
   - Suggested fix (if you have one)

2. Allow reasonable time for the maintainers to assess and respond before public disclosure.

### What to Expect

- Acknowledgment of your report within 7 days
- Regular updates on investigation progress
- Credit in any security advisory (if desired)

## Security Considerations for Users

### Important Disclaimer

This repository is a **reference scaffold** and starting point for policy-as-code implementation. It is **not** a production-ready security solution.

Before deploying these policies:

1. **Review and adapt** all rules to your environment and risk profile
2. **Test thoroughly** with your AWS account setup
3. **Do not use as-is** without understanding the implications
4. **Monitor** policy behavior in your CI/CD pipeline
5. **Update regularly** as new AWS services and threat models emerge

### Best Practices

- Store policy code in version control with branch protection
- Require code review and testing before merging policy changes
- Audit policy evaluation logs regularly
- Keep OPA and dependencies updated
- Use least-privilege IAM roles for policy enforcement

## Dependencies

This project depends on:

- **OPA (Open Policy Agent)**: Security advisory tracking available at https://www.openpolicyagent.org/
- **Python**: For metadata validation scripts

Keep these dependencies updated to receive security patches.

## License

This project is licensed under the MIT License. See `LICENSE` for details.
