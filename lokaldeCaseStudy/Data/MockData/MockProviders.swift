//
//  MockProviders.swift
//  lokaldeCaseStudy
//
//  A curated set of providers covering every country, several
//  specialties and intentionally varied levels of completeness so
//  that null/empty UI states are exercised by real data.
//

import Foundation

enum MockProviders {
    static let all: [Provider] = [
        Provider(
            id: "p-001",
            name: "Dr. Ayse Demir",
            specialty: MockSpecialties.cardiology,
            type: nil,
            country: MockCountries.turkey,
            city: MockCities.istanbul,
            rating: 4.8,
            reviewCount: 248,
            bio: "Interventional cardiologist with 15 years of experience in coronary care and preventive cardiology programs across Europe.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+90 212 555 0101",
                email: "ayse.demir@example.com",
                website: "https://example.com/aysedemir",
                address: "Levent Mah. 12, Istanbul"
            )
        ),
        Provider(
            id: "p-002",
            name: "Acibadem Hospital Maslak",
            specialty: MockSpecialties.generalPractice,
            type: .hospital,
            country: MockCountries.turkey,
            city: MockCities.istanbul,
            rating: 4.5,
            reviewCount: 1820,
            bio: "Full-service private hospital offering 24/7 emergency care, advanced imaging and a multilingual staff.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+90 212 304 4444",
                email: nil,
                website: "https://example.com/acibadem",
                address: "Maslak Mah., Sariyer, Istanbul"
            )
        ),
        Provider(
            id: "p-003",
            name: "Dr. Mehmet Yildiz",
            specialty: MockSpecialties.orthopedics,
            type: nil,
            country: MockCountries.turkey,
            city: MockCities.ankara,
            rating: 4.6,
            reviewCount: 102,
            bio: nil,
            imageURL: nil,
            contact: ProviderContact(
                phone: "+90 312 555 0202",
                email: "mehmet.yildiz@example.com",
                website: nil,
                address: "Cankaya, Ankara"
            )
        ),
        Provider(
            id: "p-004",
            name: "Aegean Eye Clinic",
            specialty: MockSpecialties.ophthalmology,
            type: .clinic,
            country: MockCountries.turkey,
            city: MockCities.izmir,
            rating: 4.2,
            reviewCount: 76,
            bio: "Boutique eye clinic specialising in cataract surgery and refractive procedures.",
            imageURL: nil,
            contact: ProviderContact(
                phone: nil,
                email: "info@example.com",
                website: "https://example.com/aegeaneye",
                address: nil
            )
        ),
        Provider(
            id: "p-005",
            name: "Dr. Selin Kara",
            specialty: MockSpecialties.pediatrics,
            type: nil,
            country: MockCountries.turkey,
            city: MockCities.bursa,
            rating: nil,
            reviewCount: 0,
            bio: "Newly opened practice focusing on early childhood development and family-centered care.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+90 224 555 0303",
                email: nil,
                website: nil,
                address: "Nilufer, Bursa"
            )
        ),
        Provider(
            id: "p-006",
            name: "Dr. Lukas Becker",
            specialty: MockSpecialties.neurology,
            type: nil,
            country: MockCountries.germany,
            city: MockCities.berlin,
            rating: 4.9,
            reviewCount: 412,
            bio: "Consultant neurologist focused on movement disorders and headache medicine. Board-certified since 2009.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+49 30 555 0123",
                email: "lukas.becker@example.com",
                website: "https://example.com/lbecker",
                address: "Mitte, Berlin"
            )
        ),
        Provider(
            id: "p-007",
            name: "Charite Dermatology Center",
            specialty: MockSpecialties.dermatology,
            type: .clinic,
            country: MockCountries.germany,
            city: MockCities.berlin,
            rating: 4.3,
            reviewCount: 530,
            bio: nil,
            imageURL: nil,
            contact: ProviderContact(
                phone: nil,
                email: nil,
                website: "https://example.com/charite-derm",
                address: "Charite Campus, Berlin"
            )
        ),
        Provider(
            id: "p-008",
            name: "Dr. Anna Hoffmann",
            specialty: MockSpecialties.psychiatry,
            type: nil,
            country: MockCountries.germany,
            city: MockCities.munich,
            rating: 4.7,
            reviewCount: 89,
            bio: "Cognitive behavioural therapy and adult ADHD assessments. Sessions available in German and English.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+49 89 555 0456",
                email: "anna.hoffmann@example.com",
                website: nil,
                address: nil
            )
        ),
        Provider(
            id: "p-009",
            name: "Hamburg Dental Studio",
            specialty: MockSpecialties.dentistry,
            type: .clinic,
            country: MockCountries.germany,
            city: MockCities.hamburg,
            rating: 4.4,
            reviewCount: 156,
            bio: "Modern dental studio offering cosmetic dentistry, implants and family care.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+49 40 555 0789",
                email: "hello@example.com",
                website: "https://example.com/hamburgdental",
                address: "Altona, Hamburg"
            )
        ),

        Provider(
            id: "p-010",
            name: "Dr. James Whitfield",
            specialty: MockSpecialties.cardiology,
            type: nil,
            country: MockCountries.unitedKingdom,
            city: MockCities.london,
            rating: 4.8,
            reviewCount: 612,
            bio: "Senior consultant cardiologist at a leading London teaching hospital, with a focus on heart failure programmes.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+44 20 7000 0001",
                email: "james.whitfield@example.com",
                website: "https://example.com/jwhitfield",
                address: "Harley Street, London"
            )
        ),
        Provider(
            id: "p-011",
            name: "London Bridge Clinic",
            specialty: MockSpecialties.generalPractice,
            type: .clinic,
            country: MockCountries.unitedKingdom,
            city: MockCities.london,
            rating: 4.1,
            reviewCount: 274,
            bio: nil,
            imageURL: nil,
            contact: ProviderContact(
                phone: "+44 20 7000 1234",
                email: nil,
                website: nil,
                address: "London Bridge, London"
            )
        ),
        Provider(
            id: "p-012",
            name: "Dr. Sophia Patel",
            specialty: MockSpecialties.pediatrics,
            type: nil,
            country: MockCountries.unitedKingdom,
            city: MockCities.manchester,
            rating: 4.6,
            reviewCount: 134,
            bio: "Paediatrician with a special interest in allergy and asthma in children.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+44 161 555 0011",
                email: "sophia.patel@example.com",
                website: "https://example.com/spatel",
                address: nil
            )
        ),

        Provider(
            id: "p-013",
            name: "Dr. Erik Lindberg",
            specialty: MockSpecialties.orthopedics,
            type: nil,
            country: MockCountries.sweden,
            city: MockCities.stockholm,
            rating: 4.5,
            reviewCount: 198,
            bio: "Sports orthopaedics consultant working with national-level athletes.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+46 8 555 0011",
                email: "erik.lindberg@example.com",
                website: nil,
                address: "Sodermalm, Stockholm"
            )
        ),
        Provider(
            id: "p-014",
            name: "Karolinska Neuro Center",
            specialty: MockSpecialties.neurology,
            type: .clinic,
            country: MockCountries.sweden,
            city: MockCities.stockholm,
            rating: 4.7,
            reviewCount: 320,
            bio: "Research-driven neurology centre with strengths in MS and Parkinson disease.",
            imageURL: nil,
            contact: ProviderContact(
                phone: nil,
                email: "info@example.com",
                website: "https://example.com/karolinska-neuro",
                address: "Solna, Stockholm"
            )
        ),
        Provider(
            id: "p-015",
            name: "Dr. Linnea Bergstrom",
            specialty: MockSpecialties.dermatology,
            type: nil,
            country: MockCountries.sweden,
            city: MockCities.gothenburg,
            rating: 4.2,
            reviewCount: 58,
            bio: nil,
            imageURL: nil,
            contact: ProviderContact(
                phone: "+46 31 555 0033",
                email: nil,
                website: nil,
                address: nil
            )
        ),

        Provider(
            id: "p-016",
            name: "Dr. Olivia Martinez",
            specialty: MockSpecialties.psychiatry,
            type: nil,
            country: MockCountries.unitedStates,
            city: MockCities.newYork,
            rating: 4.9,
            reviewCount: 510,
            bio: "Psychiatrist specialising in mood disorders and trauma-informed care.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+1 212 555 0100",
                email: "olivia.martinez@example.com",
                website: "https://example.com/omartinez",
                address: "Upper East Side, New York"
            )
        ),
        Provider(
            id: "p-017",
            name: "Manhattan Children's Clinic",
            specialty: MockSpecialties.pediatrics,
            type: .clinic,
            country: MockCountries.unitedStates,
            city: MockCities.newYork,
            rating: 4.6,
            reviewCount: 287,
            bio: "Family-friendly pediatric clinic open seven days a week.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+1 212 555 0202",
                email: "hello@example.com",
                website: nil,
                address: "Midtown, New York"
            )
        ),
        Provider(
            id: "p-018",
            name: "Dr. Marcus Bell",
            specialty: MockSpecialties.cardiology,
            type: nil,
            country: MockCountries.unitedStates,
            city: MockCities.boston,
            rating: 4.7,
            reviewCount: 412,
            bio: "Cardiac electrophysiology specialist, focused on atrial fibrillation management.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+1 617 555 0303",
                email: "marcus.bell@example.com",
                website: "https://example.com/mbell",
                address: nil
            )
        ),
        Provider(
            id: "p-019",
            name: "Bay Area Vet Hospital",
            specialty: MockSpecialties.veterinary,
            type: .hospital,
            country: MockCountries.unitedStates,
            city: MockCities.sanFrancisco,
            rating: 4.4,
            reviewCount: 198,
            bio: "Full-service animal hospital with 24/7 emergency care and a dedicated equine team.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+1 415 555 0404",
                email: nil,
                website: "https://example.com/bayareavet",
                address: "Mission District, San Francisco"
            )
        ),
        Provider(
            id: "p-020",
            name: "Dr. Hannah Cole",
            specialty: MockSpecialties.dentistry,
            type: nil,
            country: MockCountries.unitedStates,
            city: MockCities.sanFrancisco,
            rating: nil,
            reviewCount: nil,
            bio: nil,
            imageURL: nil,
            contact: ProviderContact(
                phone: nil,
                email: nil,
                website: nil,
                address: nil
            )
        ),
        Provider(
            id: "p-021",
            name: "Stockholm Veterinary Clinic",
            specialty: MockSpecialties.veterinary,
            type: .clinic,
            country: MockCountries.sweden,
            city: MockCities.stockholm,
            rating: 4.3,
            reviewCount: 64,
            bio: "Small-animal practice with on-site lab and imaging.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+46 8 555 0044",
                email: "vet@example.com",
                website: nil,
                address: "Vasastan, Stockholm"
            )
        ),
        Provider(
            id: "p-022",
            name: "Dr. Karim Aslan",
            specialty: MockSpecialties.ophthalmology,
            type: nil,
            country: MockCountries.turkey,
            city: MockCities.istanbul,
            rating: 4.7,
            reviewCount: 215,
            bio: "Refractive surgeon with over 10,000 LASIK procedures performed.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+90 212 555 0404",
                email: "karim.aslan@example.com",
                website: "https://example.com/karslan",
                address: "Kadikoy, Istanbul"
            )
        ),
        Provider(
            id: "p-023",
            name: "Dr. Greta Schmidt",
            specialty: MockSpecialties.generalPractice,
            type: nil,
            country: MockCountries.germany,
            city: MockCities.munich,
            rating: 4.1,
            reviewCount: 41,
            bio: "General practitioner accepting new patients of all ages.",
            imageURL: nil,
            contact: ProviderContact(
                phone: nil,
                email: "greta.schmidt@example.com",
                website: nil,
                address: "Schwabing, Munich"
            )
        ),
        Provider(
            id: "p-024",
            name: "Dr. Ravi Iyer",
            specialty: MockSpecialties.dermatology,
            type: nil,
            country: MockCountries.unitedKingdom,
            city: MockCities.london,
            rating: 4.5,
            reviewCount: 167,
            bio: nil,
            imageURL: nil,
            contact: ProviderContact(
                phone: "+44 20 7000 5566",
                email: nil,
                website: "https://example.com/riyer",
                address: nil
            )
        ),
        Provider(
            id: "p-025",
            name: "Dr. Emily Carter",
            specialty: MockSpecialties.psychiatry,
            type: nil,
            country: MockCountries.unitedStates,
            city: MockCities.boston,
            rating: 4.6,
            reviewCount: 122,
            bio: "Psychiatric care for adults with a focus on anxiety and burnout recovery.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+1 617 555 0505",
                email: "emily.carter@example.com",
                website: nil,
                address: "Back Bay, Boston"
            )
        ),

        // MARK: - Pharmacies
        // Pharmacies and laboratories carry no medical specialty;
        // their classification is `type` (`.pharmacy` / `.laboratory`).
        Provider(
            id: "p-026",
            name: "Istanbul Central Pharmacy",
            specialty: nil,
            type: .pharmacy,
            country: MockCountries.turkey,
            city: MockCities.istanbul,
            rating: 4.3,
            reviewCount: 312,
            bio: "24/7 community pharmacy with prescription delivery across Istanbul.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+90 212 555 0707",
                email: "info@example.com",
                website: "https://example.com/istanbulpharmacy",
                address: "Bagdat Cad., Kadikoy, Istanbul"
            )
        ),
        Provider(
            id: "p-027",
            name: "Berlin Apotheke",
            specialty: nil,
            type: .pharmacy,
            country: MockCountries.germany,
            city: MockCities.berlin,
            rating: 4.6,
            reviewCount: 421,
            bio: "Neighbourhood pharmacy with a homeopathic counter and same-day delivery.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+49 30 555 0908",
                email: nil,
                website: nil,
                address: "Kreuzberg, Berlin"
            )
        ),
        Provider(
            id: "p-028",
            name: "Boots Pharmacy London",
            specialty: nil,
            type: .pharmacy,
            country: MockCountries.unitedKingdom,
            city: MockCities.london,
            rating: 4.0,
            reviewCount: 89,
            bio: nil,
            imageURL: nil,
            contact: ProviderContact(
                phone: "+44 20 7000 9999",
                email: nil,
                website: "https://example.com/boots",
                address: "Oxford Street, London"
            )
        ),

        // MARK: - Laboratories
        Provider(
            id: "p-029",
            name: "Boston Bio Lab",
            specialty: nil,
            type: .laboratory,
            country: MockCountries.unitedStates,
            city: MockCities.boston,
            rating: 4.8,
            reviewCount: 612,
            bio: "Comprehensive diagnostic laboratory specialising in molecular pathology and genetic testing.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+1 617 555 1010",
                email: "labs@example.com",
                website: "https://example.com/bostonbio",
                address: "Cambridge St., Boston"
            )
        ),
        Provider(
            id: "p-030",
            name: "Karolinska Diagnostic Lab",
            specialty: nil,
            type: .laboratory,
            country: MockCountries.sweden,
            city: MockCities.stockholm,
            rating: 4.7,
            reviewCount: 245,
            bio: "Reference laboratory offering blood, imaging and pathology services for affiliated hospitals.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+46 8 555 0707",
                email: nil,
                website: nil,
                address: "Solna, Stockholm"
            )
        ),

        // MARK: - Dietitians
        Provider(
            id: "p-031",
            name: "Dr. Aylin Demir",
            specialty: MockSpecialties.dietetics,
            type: nil,
            country: MockCountries.turkey,
            city: MockCities.izmir,
            rating: 4.8,
            reviewCount: 184,
            bio: "Registered dietitian focusing on metabolic health, sports nutrition and family meal planning.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+90 232 555 0606",
                email: "aylin.demir@example.com",
                website: "https://example.com/aylindemir",
                address: "Alsancak, Izmir"
            )
        ),
        Provider(
            id: "p-032",
            name: "Munich Nutrition Clinic",
            specialty: MockSpecialties.dietetics,
            type: .clinic,
            country: MockCountries.germany,
            city: MockCities.munich,
            rating: 4.5,
            reviewCount: 98,
            bio: "Multi-disciplinary nutrition clinic combining dietetics, endocrinology and behavioural coaching.",
            imageURL: nil,
            contact: ProviderContact(
                phone: "+49 89 555 0707",
                email: "hello@example.com",
                website: "https://example.com/munichnutrition",
                address: "Maxvorstadt, Munich"
            )
        )
    ]
}
