# fayyaa_core/services.py
import requests
import uuid
from django.conf import settings

class FaydaService:
    """
    Simulates the 2026 Fayda eSignet (OIDC) eKYC Sync.
    In the real world, this would use an OAuth2 flow.
    """
    @staticmethod
    def sync_patient_by_id(fayda_number):
        # MOCK: In production, you'd call https://id.gov.et/api/v1/ekyc
        # We are simulating the 'One Person, One Identity' principle.
        mock_fayda_db = {
            "1234-5678-9012": {
                "full_name": "Abebe Bekele",
                "dob": "1992-04-12",
                "blood_type": "O+",
                "region": "Oromia",
                "emergency_contact": "+251911XXXXXX"
            }
        }
        return mock_fayda_db.get(fayda_number, None)

class CBEStarPayService:
    """
    Simulates the new January 2026 CBE 'Star Pay' Gateway integration.
    This is the key to digitizing the Idir.
    """
    @staticmethod
    def process_idir_claim(idir_id, amount_birr, hospital_id):
        # Star Pay allows for 'Offline-First' verification tokens.
        transaction_id = f"STP-{uuid.uuid4().hex[:8].upper()}"
        
        # MOCK: Simulating a successful request to CBE's core banking
        return {
            "status": "SUCCESS",
            "transaction_id": transaction_id,
            "merchant_name": f"Hospital_{hospital_id}",
            "amount_paid": amount_birr,
            "msg": "Payment released via CBE Star Pay"
        }

# fayyaa_core/views.py
from rest_framework.views import APIView
from rest_framework.response import Response

class NegadrasDemoView(APIView):
    """
    The 'One-Click' View for the judges.
    """
    def post(self, request):
        fayda_id = request.data.get('fayda_id')
        hospital_id = "HOSP-ADDIS-001"
        
        # 1. Sync Patient (The 'Fayda' Magic)
        patient_data = FaydaService.sync_patient_by_id(fayda_id)
        if not patient_data:
            return Response({"error": "Fayda ID not found"}, status=404)

        # 2. Process Auto-Payment (The 'CBE' Magic)
        # Assuming a fixed demo cost for the judges
        payment = CBEStarPayService.process_idir_claim("IDIR-123", 500, hospital_id)

        return Response({
            "patient": patient_data,
            "payment_status": payment,
            "message": "Fayyaa-Core: Identity Verified & Payment Secured."
        })
