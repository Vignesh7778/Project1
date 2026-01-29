import json
from datetime import datetime

class ReportGenerator:
    @staticmethod
    def generate_html_report(case_data: dict, evidence_list: list):
        """
        Generates a simple HTML forensic report.
        """
        html_content = f"""
        <html>
        <head>
            <style>
                body {{ font-family: Arial, sans-serif; margin: 40px; }}
                h1 {{ color: #2c3e50; }}
                .header {{ background: #ecf0f1; padding: 20px; border-radius: 5px; }}
                .evidence {{ margin-top: 20px; border: 1px solid #bdc3c7; padding: 15px; }}
                .risk-high {{ color: red; font-weight: bold; }}
            </style>
        </head>
        <body>
            <div class="header">
                <h1>ForensiX AI - Investigation Report</h1>
                <p><strong>Case ID:</strong> {case_data.get('id')}</p>
                <p><strong>Title:</strong> {case_data.get('title')}</p>
                <p><strong>Date:</strong> {datetime.now().strftime("%Y-%m-%d %H:%M:%S")}</p>
            </div>
            
            <h2>Executive Summary</h2>
            <p>This report details the forensic analysis conducted on digital evidence associated with the case.</p>
            
            <h2>Evidence Analysis</h2>
        """
        
        for item in evidence_list:
            risk_class = "risk-high" if item.get('risk_score', 0) > 70 else ""
            html_content += f"""
            <div class="evidence">
                <h3>File: {item.get('filename')}</h3>
                <p><strong>Type:</strong> {item.get('file_type')}</p>
                <p><strong>Hash:</strong> {item.get('file_hash')}</p>
                <p><strong>Risk Score:</strong> <span class="{risk_class}">{item.get('risk_score', 'N/A')}</span></p>
                <p><strong>Verdict:</strong> {item.get('verdict', 'Pending')}</p>
            </div>
            """
            
        html_content += """
        </body>
        </html>
        """
        return html_content
