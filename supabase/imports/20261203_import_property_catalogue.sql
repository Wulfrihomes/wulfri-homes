-- Prepared from the verified JSON mapping and current Wulfri Homes records.
-- Inserts only; existing matching rows are preserved. No import has been executed.
BEGIN;

CREATE TEMP TABLE _property_catalogue_import_stage (
  source_key TEXT PRIMARY KEY,
  target_slug TEXT NOT NULL UNIQUE,
  action TEXT NOT NULL CHECK (action IN ('match_existing', 'create_new')),
  estate_data JSONB NOT NULL CHECK (JSONB_TYPEOF(estate_data) = 'object'),
  offering_data JSONB NOT NULL CHECK (JSONB_TYPEOF(offering_data) = 'object'),
  options JSONB NOT NULL CHECK (JSONB_TYPEOF(options) = 'array'),
  media JSONB NOT NULL CHECK (JSONB_TYPEOF(media) = 'array')
) ON COMMIT DROP;

INSERT INTO _property_catalogue_import_stage (
  source_key, target_slug, action, estate_data, offering_data, options, media
)
SELECT source_key, target_slug, action, estate_data, offering_data, options, media
FROM jsonb_to_recordset($property_catalogue_payload$
[
  {
    "source_key": "country-home",
    "target_slug": "country-home-estate",
    "action": "match_existing",
    "estate_data": {
      "name": "Country Home Estate",
      "location": "Iddo-Ibadan, Along Ido-Eruwa Road",
      "city": "Ibadan",
      "state": "Oyo",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Ido",
      "locality": "Ido",
      "development_corridor": "Along Ido-Eruwa Road",
      "tagline": "Serene and accessible estate development in Iddo, Ibadan",
      "description": "Country Home Estate offers a blend of natural serenity and fast-developing infrastructure in Iddo-Ibadan. Strategically situated along the Ido-Eruwa road, this estate features verified title, essential modern amenities, and highly affordable payment plans.",
      "status": "active",
      "developer": "By Lexshield Properties Limited",
      "featured": true
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "country-home",
      "slug": "country-home-estate",
      "name": "Country Home Estate",
      "category": "land",
      "description": "Country Home Estate offers a blend of natural serenity and fast-developing infrastructure in Iddo-Ibadan. Strategically situated along the Ido-Eruwa road, this estate features verified title, essential modern amenities, and highly affordable payment plans.",
      "status": "active",
      "features": [
        "Perimeter Fencing",
        "24/7 Security",
        "24 Hours Electricity",
        "Good Road Network",
        "Recreational Center",
        "Drainage System",
        "Modern Tech Hub",
        "Shopping Mall",
        "World Class Educational Center"
      ],
      "price_from_display": "₦1.7M",
      "currency_code": "NGN",
      "detail_content": {
        "source_status": "Selling Fast",
        "plotSizes": [
          "300 sqm",
          "500 sqm"
        ],
        "paymentPlans": [
          {
            "label": "0-3 Months (300sqm)",
            "value": "₦1.7M"
          },
          {
            "label": "0-3 Months (500sqm)",
            "value": "₦2.7M"
          }
        ],
        "pricingTiers": [
          {
            "title": "Residential 300sqm",
            "popular": false,
            "plans": [
              {
                "label": "0-3 Months",
                "value": "₦1.7M"
              },
              {
                "label": "6 Months Plan",
                "value": "₦2M"
              },
              {
                "label": "12 Months Plan",
                "value": "₦2.5M"
              },
              {
                "label": "18 Months Plan",
                "value": "₦3M"
              }
            ]
          },
          {
            "title": "Residential 500sqm",
            "popular": true,
            "plans": [
              {
                "label": "0-3 Months",
                "value": "₦2.7M"
              },
              {
                "label": "6 Months Plan",
                "value": "₦3M"
              },
              {
                "label": "12 Months Plan",
                "value": "₦3.5M"
              },
              {
                "label": "18 Months Plan",
                "value": "₦4M"
              }
            ]
          },
          {
            "title": "Statutory Fee Breakdown",
            "popular": false,
            "plans": [
              {
                "label": "0-3 Months",
                "value": "₦1.8M"
              },
              {
                "label": "6 Months",
                "value": "₦2M"
              },
              {
                "label": "12 Months",
                "value": "₦2.2M"
              },
              {
                "label": "18 Months",
                "value": "₦2.5M"
              }
            ]
          }
        ],
        "project_detail_content": {
          "eyebrow": "Why Country Home Estate",
          "heading": "Affordable luxury and serene living along Ido-Eruwa Road.",
          "previewHeading": "Life at Country Home Estate.",
          "highlights": [
            {
              "title": "Low Entry Deposit",
              "desc": "Start your investment journey with an initial deposit of ₦300K"
            },
            {
              "title": "Comprehensive Infrastructure",
              "desc": "Equipped with modern tech hub, educational center, and shopping mall"
            },
            {
              "title": "Flexible Payment Terms",
              "desc": "Convenient payment plans structured up to 18 months"
            },
            {
              "title": "Strategic Corridor",
              "desc": "Located along Ido-Eruwa Road, Iddo-Ibadan with high growth potential"
            }
          ],
          "galleryPreview": [
            "https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=1200&q=80",
            "https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=1200&q=80"
          ]
        }
      }
    },
    "options": [],
    "media": [
      {
        "source_media_key": "wulfri-homes:country-home-estate:image:01",
        "media_type": "photo",
        "title": "Country Home Estate image 1",
        "url": "https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=1920&q=80",
        "metadata": {
          "source_field": "heroImage"
        },
        "display_order": 1,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:country-home-estate:image:02",
        "media_type": "photo",
        "title": "Country Home Estate image 2",
        "url": "https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=1200&q=80",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 1
        },
        "display_order": 2,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:country-home-estate:image:03",
        "media_type": "photo",
        "title": "Country Home Estate image 3",
        "url": "https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=1200&q=80",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 2
        },
        "display_order": 3,
        "status": "published",
        "source_origin": "wulfri-homes"
      }
    ]
  },
  {
    "source_key": "lushville-estate",
    "target_slug": "lushville-estate",
    "action": "match_existing",
    "estate_data": {
      "name": "Lushville Estate",
      "location": "Lamini-Apete, Ibadan",
      "city": "Ibadan",
      "state": "Oyo",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Ido",
      "locality": "Lamini, Apete",
      "development_corridor": "Off Apete-Awotan Road",
      "tagline": "Now selling in Ibadan — developed by Lexshield Properties",
      "description": "A master-planned residential estate designed to offer a blend of modern living and serene environments, with state-of-the-art amenities and green spaces. This project focuses on providing premium lifestyle for residents and subscribers.",
      "status": "active",
      "developer": "By Lexshield Properties Limited",
      "featured": true,
      "map_embed_url": "https://www.google.com/maps/embed?pb=!1m17!1m12!1m3!1d3955.7119340373706!2d3.82059207500206!3d7.497021992515315!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m2!1m1!2zN8KwMjknNDkuMyJOIDPCsDQ5JzIzLjQiRQ!5e0!3m2!1sen!2sng!4v1783673742916!5m2!1sen!2sng",
      "map_url": "https://goo.gl/maps/cEpwqDCnDJavJ58b7",
      "youtube_video_id": "jmngF0VY2Pw"
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "lushville-estate",
      "slug": "lushville-estate",
      "name": "Lushville Estate",
      "category": "land",
      "description": "A master-planned residential estate designed to offer a blend of modern living and serene environments, with state-of-the-art amenities and green spaces. This project focuses on providing premium lifestyle for residents and subscribers.",
      "status": "active",
      "features": [
        "24/7 Security",
        "Perimeter Fencing",
        "Interlocked Roads",
        "Underground Drainage",
        "Street Lighting",
        "Estate Gate House"
      ],
      "price_from_display": "₦5.1M",
      "currency_code": "NGN",
      "detail_content": {
        "source_status": "Selling Fast",
        "plotSizes": [
          "300 sqm",
          "500 sqm",
          "Commercial"
        ],
        "paymentPlans": [
          {
            "label": "Instant (300sqm)",
            "value": "₦5.1M"
          },
          {
            "label": "Instant (500sqm)",
            "value": "₦7.3M"
          },
          {
            "label": "Instant (Commercial)",
            "value": "₦8.5M"
          }
        ],
        "pricingTiers": [
          {
            "title": "Standard 300sqm",
            "plans": [
              {
                "label": "Outright Payment",
                "value": "₦5.1M"
              },
              {
                "label": "3 Months Installment",
                "value": "₦5.6M"
              }
            ]
          },
          {
            "title": "Premium 500sqm",
            "popular": true,
            "plans": [
              {
                "label": "Outright Payment",
                "value": "₦7.3M"
              },
              {
                "label": "3 Months Installment",
                "value": "₦7.9M"
              }
            ]
          }
        ],
        "project_detail_content": {
          "eyebrow": "Why Lushville Estate",
          "heading": "Developed for comfort, value and long-term growth.",
          "previewHeading": "A polished estate experience from the first impression.",
          "highlights": [
            {
              "title": "Verified C of O Title",
              "desc": "Genuine title with government-backed documentation"
            },
            {
              "title": "25% ROI Projected",
              "desc": "Fast-appreciating corridor with proven historical growth"
            },
            {
              "title": "Flexible Payment",
              "desc": "Outright, 3, 6, 12 and 18-month structured plans"
            },
            {
              "title": "Full Infrastructure",
              "desc": "Roads, drainage, security, street lighting delivered"
            },
            {
              "title": "Ready for Allocation",
              "desc": "Physical allocation within 30 days of full payment"
            }
          ],
          "galleryPreview": [
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1784176979/lushville-1-e1751887400545-768x839_nwuv1g.jpg",
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1784176884/Untitled1_vvt4iv.png",
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1784176979/lushville-e1751887638946_dqmpwj.jpg"
          ]
        }
      }
    },
    "options": [],
    "media": [
      {
        "source_media_key": "wulfri-homes:lushville-estate:image:01",
        "media_type": "photo",
        "title": "Lushville Estate image 1",
        "url": "https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=1920&q=80",
        "metadata": {
          "source_field": "heroImage"
        },
        "display_order": 1,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:lushville-estate:image:02",
        "media_type": "photo",
        "title": "Lushville Estate image 2",
        "url": "https://res.cloudinary.com/vxtwsudt/image/upload/v1784176979/lushville-1-e1751887400545-768x839_nwuv1g.jpg",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 1
        },
        "display_order": 2,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:lushville-estate:image:03",
        "media_type": "photo",
        "title": "Lushville Estate image 3",
        "url": "https://res.cloudinary.com/vxtwsudt/image/upload/v1784176884/Untitled1_vvt4iv.png",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 2
        },
        "display_order": 3,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:lushville-estate:image:04",
        "media_type": "photo",
        "title": "Lushville Estate image 4",
        "url": "https://res.cloudinary.com/vxtwsudt/image/upload/v1784176979/lushville-e1751887638946_dqmpwj.jpg",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 3
        },
        "display_order": 4,
        "status": "published",
        "source_origin": "wulfri-homes"
      }
    ]
  },
  {
    "source_key": "zylus-olumo-pride",
    "target_slug": "zylus-olumo-pride",
    "action": "match_existing",
    "estate_data": {
      "name": "Zylus Olumo Pride",
      "location": "Abeokuta",
      "city": "Abeokuta",
      "state": "Ogun",
      "country": "Nigeria",
      "country_code": "NG",
      "locality": "Oke-Mosan",
      "development_corridor": "Along Housing Corporation / Olomore axis",
      "tagline": "Prime real estate backed by Government Allocation in Abeokuta",
      "description": "Zylus Olumo Pride offers secure, high-value land allocation in Abeokuta, Ogun State. Featuring guaranteed Government Allocation titles and flexible monthly installment options, it provides peace of mind for both residential builders and savvy investors.",
      "status": "active",
      "developer": "By Zylus Group International",
      "featured": true
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "zylus-olumo-pride",
      "slug": "zylus-olumo-pride",
      "name": "Zylus Olumo Pride",
      "category": "land",
      "description": "Zylus Olumo Pride offers secure, high-value land allocation in Abeokuta, Ogun State. Featuring guaranteed Government Allocation titles and flexible monthly installment options, it provides peace of mind for both residential builders and savvy investors.",
      "status": "active",
      "features": [
        "Government Allocation Title",
        "Gated Community",
        "Perimeter Fencing",
        "Paved Road Network",
        "Electricity Grid Connection",
        "24/7 Security"
      ],
      "price_from_display": "₦5.5M",
      "currency_code": "NGN",
      "detail_content": {
        "source_status": "Selling Fast",
        "plotSizes": [
          "550 sqm"
        ],
        "paymentPlans": [
          {
            "label": "Outright Payment",
            "value": "₦5.5M"
          },
          {
            "label": "0-3 Months",
            "value": "₦6M"
          },
          {
            "label": "3-6 Months",
            "value": "₦6.5M"
          },
          {
            "label": "7-12 Months",
            "value": "₦7.5M"
          }
        ],
        "pricingTiers": [
          {
            "title": "Standard Plot 550sqm",
            "popular": true,
            "plans": [
              {
                "label": "Outright Payment",
                "value": "₦5.5M"
              },
              {
                "label": "0-3 Months Plan",
                "value": "₦6M"
              },
              {
                "label": "3-6 Months Plan",
                "value": "₦6.5M"
              },
              {
                "label": "7-12 Months Plan",
                "value": "₦7.5M"
              }
            ]
          }
        ],
        "project_detail_content": {
          "eyebrow": "Why Zylus Olumo Pride",
          "heading": "Guaranteed Government Allocation in the heart of Abeokuta.",
          "previewHeading": "Life at Zylus Olumo Pride.",
          "highlights": [
            {
              "title": "Government Allocation",
              "desc": "Guaranteed land documentation backed by government allocation"
            },
            {
              "title": "Prime Abeokuta Location",
              "desc": "Situated in a prime and accessible zone in Ogun State"
            },
            {
              "title": "Structured Monthly Plans",
              "desc": "Clear monthly installment plans up to 12 months with low initial deposit"
            },
            {
              "title": "High Capital Appreciation",
              "desc": "Positioned in one of Abeokuta's fastest-growing residential hubs"
            }
          ],
          "galleryPreview": [
            "https://images.unsplash.com/photo-1542601906990-b4d3fb778b09?w=1200&q=80",
            "https://images.unsplash.com/photo-1600585154526-990dced4db0d?w=1200&q=80"
          ]
        }
      }
    },
    "options": [],
    "media": [
      {
        "source_media_key": "wulfri-homes:zylus-olumo-pride:image:01",
        "media_type": "photo",
        "title": "Zylus Olumo Pride image 1",
        "url": "https://images.unsplash.com/photo-1542601906990-b4d3fb778b09?w=1920&q=80",
        "metadata": {
          "source_field": "heroImage"
        },
        "display_order": 1,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:zylus-olumo-pride:image:02",
        "media_type": "photo",
        "title": "Zylus Olumo Pride image 2",
        "url": "https://images.unsplash.com/photo-1542601906990-b4d3fb778b09?w=1200&q=80",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 1
        },
        "display_order": 2,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:zylus-olumo-pride:image:03",
        "media_type": "photo",
        "title": "Zylus Olumo Pride image 3",
        "url": "https://images.unsplash.com/photo-1600585154526-990dced4db0d?w=1200&q=80",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 2
        },
        "display_order": 3,
        "status": "published",
        "source_origin": "wulfri-homes"
      }
    ]
  },
  {
    "source_key": "emirates-parks-and-gardens",
    "target_slug": "emirates-parks-gardens",
    "action": "match_existing",
    "estate_data": {
      "name": "Emirates Parks & Gardens",
      "location": "Ewu-Ode before Interchange, Mowe-Ofada",
      "city": "Sagamu",
      "state": "Ogun",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Sagamu",
      "locality": "Ewu-Ode",
      "development_corridor": "Off Lagos-Ibadan Expressway, before Sagamu Interchange",
      "tagline": "Premium residential estate with high ROI",
      "description": "A meticulously master-planned residential estate strategically located along the Lagos-Ibadan corridor. Emirates Parks & Gardens offers verified C of O titles, world-class infrastructure and flexible payment plans engineered for long-term wealth creation.",
      "status": "active",
      "developer": "By Lexshield Properties Limited",
      "featured": true,
      "youtube_video_id": "6UrhYvxpseM"
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "emirates-parks-and-gardens",
      "slug": "emirates-parks-gardens",
      "name": "Emirates Parks & Gardens",
      "category": "land",
      "description": "A meticulously master-planned residential estate strategically located along the Lagos-Ibadan corridor. Emirates Parks & Gardens offers verified C of O titles, world-class infrastructure and flexible payment plans engineered for long-term wealth creation.",
      "status": "active",
      "features": [
        "24/7 Security",
        "Perimeter Fencing",
        "Interlocked Road Network",
        "Underground Drainage",
        "Street Lighting",
        "Recreational Park",
        "Green Areas",
        "Estate Gate House"
      ],
      "price_from_display": "₦8.25M",
      "currency_code": "NGN",
      "detail_content": {
        "source_status": "Selling Fast",
        "plotSizes": [
          "300 sqm",
          "600 sqm",
          "Commercial"
        ],
        "paymentPlans": [
          {
            "label": "Outright (300sqm)",
            "value": "₦8.25M"
          },
          {
            "label": "Outright (600sqm)",
            "value": "₦14.5M"
          },
          {
            "label": "Outright (Commercial)",
            "value": "₦20M"
          }
        ],
        "pricingTiers": [
          {
            "title": "Residential 300sqm",
            "popular": false,
            "plans": [
              {
                "label": "Instant Payment",
                "value": "₦8.25M"
              },
              {
                "label": "0–3 Months Installment",
                "value": "₦8.85M"
              },
              {
                "label": "6 Months Plan",
                "value": "₦9.5M"
              }
            ]
          },
          {
            "title": "Residential 600sqm",
            "popular": true,
            "plans": [
              {
                "label": "Instant Payment",
                "value": "₦14.5M"
              },
              {
                "label": "0–3 Months Installment",
                "value": "₦15.5M"
              },
              {
                "label": "6 Months Plan",
                "value": "₦16.5M"
              }
            ]
          },
          {
            "title": "Commercial Plot",
            "popular": false,
            "plans": [
              {
                "label": "Instant Payment",
                "value": "₦20M"
              },
              {
                "label": "0–6 Months Installment",
                "value": "₦22M"
              }
            ]
          }
        ],
        "project_detail_content": {
          "eyebrow": "Why Emirates Parks & Gardens",
          "heading": "Built for Legacy. Priced for Growth.",
          "previewHeading": "Life at Emirates Parks.",
          "highlights": [
            {
              "title": "Verified C of O Title",
              "desc": "Genuine title with government-backed documentation"
            },
            {
              "title": "Prime Location",
              "desc": "Ewu-Ode before Interchange, Mowe-Ofada, Ogun"
            },
            {
              "title": "40% ROI Projected",
              "desc": "Fast-appreciating corridor with proven historical growth"
            },
            {
              "title": "Flexible Payment",
              "desc": "Outright, 3, 6 and 12-month structured plans"
            },
            {
              "title": "Full Infrastructure",
              "desc": "Roads, drainage, security, street lighting delivered"
            },
            {
              "title": "Ready for Allocation",
              "desc": "Physical allocation within 30 days of full payment"
            }
          ],
          "galleryPreview": [
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1783609182/5fc1b1d0-fd97-4ee0-945e-af4caba951d2_an2bmz.jpg",
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1783609181/1000008727_cdfbxg.jpg",
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1783609184/419A2164-1-scaled_c8ipws.jpg",
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1783609184/0N2A2342-scaled_rqcmck.jpg",
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1783609184/419A2313-1-scaled_myp8hi.jpg",
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1783609182/1000008728_gilcja.jpg"
          ]
        }
      }
    },
    "options": [],
    "media": [
      {
        "source_media_key": "wulfri-homes:emirates-parks-gardens:image:01",
        "media_type": "photo",
        "title": "Emirates Parks & Gardens image 1",
        "url": "https://res.cloudinary.com/vxtwsudt/image/upload/v1783607231/Emirates_Entrance_r8me9l.jpg",
        "metadata": {
          "source_field": "heroImage"
        },
        "display_order": 1,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:emirates-parks-gardens:image:02",
        "media_type": "photo",
        "title": "Emirates Parks & Gardens image 2",
        "url": "https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=1200&q=80",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 1
        },
        "display_order": 2,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:emirates-parks-gardens:image:03",
        "media_type": "photo",
        "title": "Emirates Parks & Gardens image 3",
        "url": "https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=1200&q=80",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 2
        },
        "display_order": 3,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:emirates-parks-gardens:image:04",
        "media_type": "photo",
        "title": "Emirates Parks & Gardens image 4",
        "url": "https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=1200&q=80",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 3
        },
        "display_order": 4,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:emirates-parks-gardens:image:05",
        "media_type": "photo",
        "title": "Emirates Parks & Gardens image 5",
        "url": "https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=1200&q=80",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 4
        },
        "display_order": 5,
        "status": "published",
        "source_origin": "wulfri-homes"
      }
    ]
  },
  {
    "source_key": "zylus-chrystland-city",
    "target_slug": "zylus-chrystland-city",
    "action": "match_existing",
    "estate_data": {
      "name": "Zylus Chrystland City",
      "location": "Epe, Lagos",
      "city": "Epe",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Epe",
      "locality": "Ilara",
      "development_corridor": "By St. Augustine University, Epe-Ijebu Ode Road",
      "tagline": "By St Augustine University, Epe",
      "description": "Zylus Chrystland City sits within the fast-appreciating Epe corridor, moments from the Lekki-Free Trade Zone, Dangote Refinery and the proposed international airport. A generational investment.",
      "status": "active",
      "developer": "In Partnership with Zylus Group",
      "featured": true
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "zylus-chrystland-city",
      "slug": "zylus-chrystland-city",
      "name": "Zylus Chrystland City",
      "category": "land",
      "description": "Zylus Chrystland City sits within the fast-appreciating Epe corridor, moments from the Lekki-Free Trade Zone, Dangote Refinery and the proposed international airport. A generational investment.",
      "status": "active",
      "availability_status": "available",
      "features": [
        "24/7 Security",
        "Perimeter Fencing",
        "Interlocked Road Network",
        "Underground Drainage",
        "Street Lighting",
        "Recreational Park",
        "Green Areas",
        "Estate Gate House"
      ],
      "price_from_display": "₦12M",
      "currency_code": "NGN",
      "detail_content": {
        "source_status": "Available",
        "plotSizes": [
          "300 sqm",
          "500 sqm"
        ],
        "paymentPlans": [
          {
            "label": "6 Months (300sqm)",
            "value": "₦12M"
          },
          {
            "label": "6 Months (500sqm)",
            "value": "₦20M"
          }
        ],
        "pricingTiers": [
          {
            "title": "Standard Plot (300sqm)",
            "plans": [
              {
                "label": "6 Months Payment Plan",
                "value": "₦12M"
              }
            ]
          },
          {
            "title": "Executive Plot (500sqm)",
            "plans": [
              {
                "label": "6 Months Payment Plan",
                "value": "₦20M"
              }
            ]
          }
        ],
        "project_detail_content": {
          "eyebrow": "Why Zylus Chrystland City",
          "heading": "A strategic investment in one of Lagos' most promising corridors.",
          "previewHeading": "Life at Zylus Chrystland City.",
          "highlights": [
            {
              "title": "Prime Epe Position",
              "desc": "Close to the Lekki-Free Trade Zone, Dangote Refinery and the proposed airport"
            },
            {
              "title": "High Growth Corridor",
              "desc": "Ideal for investors targeting rapid appreciation and long-term value"
            },
            {
              "title": "Flexible Ownership",
              "desc": "Structured payment options tailored to investors and end-users"
            },
            {
              "title": "Premium Infrastructure",
              "desc": "Gated perimeter, solar street lights and waterfront-ready access"
            }
          ],
          "galleryPreview": [
            "https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=1200&q=80",
            "https://images.unsplash.com/photo-1600566753086-00f18fe6ba69?w=1200&q=80"
          ]
        }
      }
    },
    "options": [],
    "media": [
      {
        "source_media_key": "wulfri-homes:zylus-chrystland-city:image:01",
        "media_type": "photo",
        "title": "Zylus Chrystland City image 1",
        "url": "https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=1920&q=80",
        "metadata": {
          "source_field": "heroImage"
        },
        "display_order": 1,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:zylus-chrystland-city:image:02",
        "media_type": "photo",
        "title": "Zylus Chrystland City image 2",
        "url": "https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=1200&q=80",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 1
        },
        "display_order": 2,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:zylus-chrystland-city:image:03",
        "media_type": "photo",
        "title": "Zylus Chrystland City image 3",
        "url": "https://images.unsplash.com/photo-1600566753086-00f18fe6ba69?w=1200&q=80",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 2
        },
        "display_order": 3,
        "status": "published",
        "source_origin": "wulfri-homes"
      }
    ]
  },
  {
    "source_key": "the-legacy",
    "target_slug": "the-legacy",
    "action": "match_existing",
    "estate_data": {
      "name": "The Legacy",
      "location": "Along Ibadan-Ijebu Ode Road, Off Lagos-Ibadan ",
      "city": "Ibadan",
      "state": "Oyo",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Oluyole",
      "locality": "Odo-Ona Nla / Oluyole",
      "development_corridor": "Along Ibadan-Ijebu Ode Road",
      "tagline": "Serene living in Ibadan's fast-growing corridor",
      "description": "A tranquil residential enclave designed for families seeking peace, security and appreciation. The Legacy features fully paved roads, mature landscaping and a fast-appreciating land value.",
      "status": "active",
      "developer": "By Wulfri Homes & Properties",
      "featured": true,
      "youtube_video_id": "bghbym1qnOs"
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "the-legacy",
      "slug": "the-legacy",
      "name": "The Legacy",
      "category": "land",
      "description": "A tranquil residential enclave designed for families seeking peace, security and appreciation. The Legacy features fully paved roads, mature landscaping and a fast-appreciating land value.",
      "status": "active",
      "availability_status": "available",
      "features": [
        "Gated Community",
        "CCTV Coverage",
        "Water Supply",
        "Recreational Zone",
        "Landscaping"
      ],
      "price_from_display": "₦17M",
      "currency_code": "NGN",
      "detail_content": {
        "source_status": "Available",
        "plotSizes": [
          "500 sqm"
        ],
        "paymentPlans": [
          {
            "label": "6 Months",
            "value": "₦17M"
          },
          {
            "label": "12 Months",
            "value": "₦18.7M"
          }
        ],
        "pricingTiers": [
          {
            "title": "Residential 500sqm",
            "plans": [
              {
                "label": "6 Months Structural Plan",
                "value": "₦17M"
              },
              {
                "label": "12 Months Structural Plan",
                "value": "₦18.7M"
              }
            ]
          }
        ],
        "project_detail_content": {
          "eyebrow": "Why The Legacy",
          "heading": "A calm, secure address with lasting value.",
          "previewHeading": "Life at The Legacy.",
          "highlights": [
            {
              "title": "Serene Location",
              "desc": "Located in a fast-growing corridor in Ibadan"
            },
            {
              "title": "Family-Friendly Design",
              "desc": "Thoughtfully planned for privacy, comfort and long-term living"
            },
            {
              "title": "Infrastructure Ready",
              "desc": "Fully paved roads, good drainage and a premium landscape setting"
            },
            {
              "title": "Strong Appreciation Outlook",
              "desc": "Positioned for sustained demand and capital growth"
            }
          ],
          "galleryPreview": [
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1784189628/The_Legacy-f000861_r9ptea.png",
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1784189628/The_Legacy-f000871_rmdkeq.png",
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1784189627/The_Legacy_uxl3td.jpg",
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1784189628/The_Legacy-f004716_qozqko.png",
            "https://res.cloudinary.com/vxtwsudt/image/upload/v1784189633/The_Legacy-f004284_bj9rfk.png"
          ]
        }
      }
    },
    "options": [],
    "media": [
      {
        "source_media_key": "wulfri-homes:the-legacy:image:01",
        "media_type": "photo",
        "title": "The Legacy image 1",
        "url": "https://res.cloudinary.com/vxtwsudt/image/upload/v1784189635/The_Legacy-f001791_zmqp7k.png",
        "metadata": {
          "source_field": "heroImage"
        },
        "display_order": 1,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:the-legacy:image:02",
        "media_type": "photo",
        "title": "The Legacy image 2",
        "url": "https://res.cloudinary.com/vxtwsudt/image/upload/v1784189628/The_Legacy-f000861_r9ptea.png",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 1
        },
        "display_order": 2,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:the-legacy:image:03",
        "media_type": "photo",
        "title": "The Legacy image 3",
        "url": "https://res.cloudinary.com/vxtwsudt/image/upload/v1784189628/The_Legacy-f000871_rmdkeq.png",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 2
        },
        "display_order": 3,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:the-legacy:image:04",
        "media_type": "photo",
        "title": "The Legacy image 4",
        "url": "https://res.cloudinary.com/vxtwsudt/image/upload/v1784189627/The_Legacy_uxl3td.jpg",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 3
        },
        "display_order": 4,
        "status": "published",
        "source_origin": "wulfri-homes"
      }
    ]
  },
  {
    "source_key": "micasa-lagos-micasa-lagos",
    "target_slug": "micasa-lagos",
    "action": "match_existing",
    "estate_data": {
      "name": "Micasa Lagos",
      "location": "Elerangbe, Ibeju Lekki",
      "city": "Ibeju-Lekki",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Ibeju-Lekki",
      "locality": "Elerangbe",
      "development_corridor": "Along Lekki-Epe Expressway corridor",
      "tagline": "Exclusive discounted plots with C of O Title in Ibeju Lekki",
      "description": "Micasa Lagos is situated in the high-growth industrial hub of Elerangbe, Ibeju Lekki. Secured with an authentic Certificate of Occupancy (C of O / Government Allocation), this gated development offers heavily discounted promo prices across premium residential and commercial plot sizes.",
      "status": "active",
      "developer": "By Wulfri Homes & Properties",
      "featured": true
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "micasa-lagos-micasa-lagos",
      "slug": "micasa-lagos",
      "name": "Micasa Lagos",
      "category": "land",
      "description": "Micasa Lagos is situated in the high-growth industrial hub of Elerangbe, Ibeju Lekki. Secured with an authentic Certificate of Occupancy (C of O / Government Allocation), this gated development offers heavily discounted promo prices across premium residential and commercial plot sizes.",
      "status": "active",
      "features": [
        "Government Allocation (C of O)",
        "Grand Gate House",
        "24/7 Security Patrol",
        "Drainage Channels",
        "Street Lighting",
        "Paved Internal Roads"
      ],
      "price_from_display": "₦19.4M",
      "currency_code": "NGN",
      "detail_content": {
        "source_status": "Selling Fast",
        "plotSizes": [
          "300 sqm",
          "500 sqm",
          "1000 sqm"
        ],
        "paymentPlans": [
          {
            "label": "300sqm Promo Price",
            "value": "₦19.4M"
          },
          {
            "label": "500sqm Promo Price",
            "value": "₦32M"
          },
          {
            "label": "1000sqm Commercial",
            "value": "₦80M"
          }
        ],
        "pricingTiers": [
          {
            "title": "300sqm Residential Plot",
            "popular": false,
            "plans": [
              {
                "label": "Pre-Launch Price",
                "value": "₦21.2M"
              },
              {
                "label": "Promo Price",
                "value": "₦19.4M"
              }
            ]
          },
          {
            "title": "500sqm Residential Plot",
            "popular": true,
            "plans": [
              {
                "label": "Pre-Launch Price",
                "value": "₦35M"
              },
              {
                "label": "Promo Price",
                "value": "₦32M"
              }
            ]
          },
          {
            "title": "1000sqm Commercial Plot",
            "popular": false,
            "plans": [
              {
                "label": "All Inclusive Price",
                "value": "₦80M"
              }
            ]
          }
        ],
        "project_detail_content": {
          "eyebrow": "Why Micasa Lagos",
          "heading": "Discounted pre-launch pricing with Certificate of Occupancy (C of O).",
          "previewHeading": "Life at Micasa Lagos.",
          "highlights": [
            {
              "title": "Certificate of Occupancy (C of O)",
              "desc": "100% verified Government Allocation land title"
            },
            {
              "title": "Massive Discount Splash",
              "desc": "Exclusive promotional pricing across residential and commercial plots"
            },
            {
              "title": "Prime Ibeju-Lekki Hub",
              "desc": "Located in Elerangbe, Ibeju Lekki, close to major economic catalysts"
            },
            {
              "title": "Commercial Opportunities",
              "desc": "1000sqm commercial allocations available all-inclusive"
            }
          ],
          "galleryPreview": [
            "https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=1200&q=80",
            "https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=1200&q=80"
          ]
        }
      }
    },
    "options": [],
    "media": [
      {
        "source_media_key": "wulfri-homes:micasa-lagos:image:01",
        "media_type": "photo",
        "title": "Micasa Lagos image 1",
        "url": "https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=1920&q=80",
        "metadata": {
          "source_field": "heroImage"
        },
        "display_order": 1,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:micasa-lagos:image:02",
        "media_type": "photo",
        "title": "Micasa Lagos image 2",
        "url": "https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=1200&q=80",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 1
        },
        "display_order": 2,
        "status": "published",
        "source_origin": "wulfri-homes"
      },
      {
        "source_media_key": "wulfri-homes:micasa-lagos:image:03",
        "media_type": "photo",
        "title": "Micasa Lagos image 3",
        "url": "https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=1200&q=80",
        "metadata": {
          "source_field": "gallery",
          "gallery_index": 2
        },
        "display_order": 3,
        "status": "published",
        "source_origin": "wulfri-homes"
      }
    ]
  },
  {
    "source_key": "manny-estate",
    "target_slug": "manny-estate",
    "action": "create_new",
    "estate_data": {
      "name": "Manny Estate",
      "location": "Majidun, Ikorodu, Lagos",
      "city": "Ikorodu",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Ikorodu",
      "locality": "Majidun",
      "development_corridor": "Along Ikorodu Road corridor",
      "tagline": "Shell-finished homes ready for your personal touch.",
      "description": "Shell-finished terrace bungalow homes in Majidun, Ikorodu, offering buyers the opportunity to personalize their interiors to suit their style and lifestyle.",
      "status": "active",
      "developer": "Imperial Homes Mortgage Bank Limited",
      "featured": false
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "manny-estate",
      "slug": "manny-estate",
      "name": "Manny Estate",
      "category": "housing",
      "description": "Shell-finished terrace bungalow homes in Majidun, Ikorodu.",
      "status": "active",
      "development_status": "under_construction_shell",
      "currency_code": "NGN"
    },
    "options": [
      {
        "source_option_key": "MANNY-2BR-BUNGALOW-SHELL",
        "label": "2-bedroom terrace bungalow (shell)",
        "unit_type": "Bungalow",
        "bedrooms": 2,
        "has_bq": false,
        "availability_status": "available",
        "development_status": "under_construction_shell",
        "price_amount": 40000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "Shell-finished 2-bedroom terrace bungalow."
        }
      },
      {
        "source_option_key": "MANNY-3BR-BUNGALOW-SHELL",
        "label": "3-bedroom terrace bungalow (shell)",
        "unit_type": "Bungalow",
        "bedrooms": 3,
        "has_bq": false,
        "availability_status": "available",
        "development_status": "under_construction_shell",
        "price_amount": 50000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "Shell-finished 3-bedroom terrace bungalow."
        }
      }
    ],
    "media": [
      {
        "source_media_key": "manny-estate-terrace-1.jpg",
        "media_type": "photo",
        "title": "Manny Estate — terrace bungalow",
        "url": "/__l5e/assets-v1/ea54abea-6b65-425d-b3cf-02ee6f550a12/manny-estate-terrace-1.jpg",
        "display_order": 1,
        "description": "Manny Estate — terrace bungalow",
        "metadata": {
          "display_order": 1,
          "featured": true
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      },
      {
        "source_media_key": "manny-estate-terrace-2.jpg",
        "media_type": "photo",
        "title": "Manny Estate — completed home",
        "url": "/__l5e/assets-v1/606bdeaf-14f0-48e1-8bdf-f5cd4fadb08f/manny-estate-terrace-2.jpg",
        "display_order": 2,
        "description": "Manny Estate — completed home",
        "metadata": {
          "display_order": 2,
          "featured": false
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      }
    ]
  },
  {
    "source_key": "marula-park",
    "target_slug": "marula-park",
    "action": "create_new",
    "estate_data": {
      "name": "Marula Park",
      "location": "Lakowe, Lagos",
      "city": "Lagos",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Ibeju-Lekki",
      "locality": "Lakowe (Lagos New Town)",
      "development_corridor": "Near Lakowe Lakes Golf & Beechwood Park",
      "tagline": "A gated community in Lagos New Town.",
      "description": "An affordable, gated residential community in Lagos New Town, close to Lakowe Lakes Golf & Country Estate and Beechwood Park I & II, with landscaped surroundings and access to the Lekki-Epe Expressway and Lekki Free Trade Zone.",
      "status": "active",
      "developer": "Imperial Homes Mortgage Bank Limited",
      "featured": false
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "marula-park",
      "slug": "marula-park",
      "name": "Marula Park",
      "category": "housing",
      "description": "Gated residential homes in Lagos New Town, Lakowe.",
      "status": "active",
      "currency_code": "NGN"
    },
    "options": [
      {
        "source_option_key": "MARULA-1BR-APARTMENT",
        "label": "1-bedroom apartment",
        "unit_type": "Apartment",
        "bedrooms": 1,
        "has_bq": false,
        "availability_status": "available",
        "price_amount": 60000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "1-bedroom apartment at Marula Park."
        }
      },
      {
        "source_option_key": "MARULA-2BR-APARTMENT",
        "label": "2-bedroom apartment",
        "unit_type": "Apartment",
        "bedrooms": 2,
        "has_bq": false,
        "availability_status": "available",
        "price_amount": 85000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "2-bedroom apartment at Marula Park."
        }
      }
    ],
    "media": [
      {
        "source_media_key": "marula-park-street.jpg",
        "media_type": "photo",
        "title": "Marula Park — community street",
        "url": "/__l5e/assets-v1/914c7270-e133-4f45-9b25-cb598a05ec7d/marula-park-street.jpg",
        "display_order": 1,
        "description": "Marula Park — community street",
        "metadata": {
          "display_order": 1,
          "featured": true
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      },
      {
        "source_media_key": "marula-park-building.jpg",
        "media_type": "photo",
        "title": "Marula Park — homes",
        "url": "/__l5e/assets-v1/ef13e71e-571f-4a65-adae-29c45ffc95be/marula-park-building.jpg",
        "display_order": 2,
        "description": "Marula Park — homes",
        "metadata": {
          "display_order": 2,
          "featured": false
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      }
    ]
  },
  {
    "source_key": "ibudo-wura",
    "target_slug": "ibudo-wura",
    "action": "create_new",
    "estate_data": {
      "name": "Ibudo-Wura",
      "location": "Lakowe, Lagos",
      "city": "Lagos",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Ibeju-Lekki",
      "locality": "Lakowe (Lagos New Town)",
      "development_corridor": "Near Lakowe Lakes Golf & Beechwood Park",
      "tagline": "Affordable modern living near Lakowe Lakes.",
      "description": "A residential estate in Lakowe, Lagos, offering ensuite one- and two-bedroom apartments near Lakowe Lakes Golf & Country Estate and Beechwood Park, with essential amenities and convenient connectivity.",
      "status": "active",
      "developer": "Imperial Homes Mortgage Bank Limited",
      "featured": false
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "ibudo-wura",
      "slug": "ibudo-wura",
      "name": "Ibudo-Wura",
      "category": "housing",
      "description": "Ensuite apartments in Lakowe.",
      "status": "active",
      "currency_code": "NGN"
    },
    "options": [
      {
        "source_option_key": "IBUDO-WURA-1BR-APARTMENT",
        "label": "1-bedroom apartment",
        "unit_type": "Apartment",
        "bedrooms": 1,
        "has_bq": false,
        "availability_status": "available",
        "price_amount": 65000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "Ensuite 1-bedroom apartment at Ibudo-Wura."
        }
      },
      {
        "source_option_key": "IBUDO-WURA-2BR-APARTMENT",
        "label": "2-bedroom apartment",
        "unit_type": "Apartment",
        "bedrooms": 2,
        "has_bq": false,
        "availability_status": "available",
        "price_amount": 93000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "Ensuite 2-bedroom apartment at Ibudo-Wura."
        }
      }
    ],
    "media": [
      {
        "source_media_key": "ibudo-wura-apartments-1.jpg",
        "media_type": "photo",
        "title": "Ibudo-Wura — apartments",
        "url": "/__l5e/assets-v1/bfddd4ac-5704-4d15-96f8-af0f88cbe257/ibudo-wura-apartments-1.jpg",
        "display_order": 1,
        "description": "Ibudo-Wura — apartments",
        "metadata": {
          "display_order": 1,
          "featured": true
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      },
      {
        "source_media_key": "ibudo-wura-aerial.jpg",
        "media_type": "photo",
        "title": "Ibudo-Wura — aerial view",
        "url": "/__l5e/assets-v1/dd151c73-642b-4f26-8297-0a8f82e93f3b/ibudo-wura-aerial.jpg",
        "display_order": 2,
        "description": "Ibudo-Wura — aerial view",
        "metadata": {
          "display_order": 2,
          "featured": false
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      }
    ]
  },
  {
    "source_key": "beacon-apartment-phase-2",
    "target_slug": "beacon-apartment-phase-2",
    "action": "create_new",
    "estate_data": {
      "name": "Beacon Apartment Phase 2",
      "location": "Command, Ipaja, Lagos",
      "city": "Lagos",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Alimosho",
      "locality": "Command, Ipaja",
      "development_corridor": "Along Command Road corridor",
      "tagline": "Comfortable, functional living at Command, Ipaja.",
      "description": "A residential development at Command, Ipaja, offering spacious, functional living designed to make homeownership more affordable.",
      "status": "active",
      "developer": "Imperial Homes Mortgage Bank Limited",
      "featured": false
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "beacon-apartment-phase-2",
      "slug": "beacon-apartment-phase-2",
      "name": "Beacon Apartment Phase 2",
      "category": "housing",
      "description": "Residential apartments at Command, Ipaja.",
      "status": "active",
      "currency_code": "NGN"
    },
    "options": [
      {
        "source_option_key": "BEACON-2BR-APARTMENT",
        "label": "2-bedroom apartment",
        "unit_type": "Apartment",
        "bedrooms": 2,
        "has_bq": false,
        "availability_status": "available",
        "price_amount": 65000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "2-bedroom apartment at Beacon Apartment Phase 2."
        }
      }
    ],
    "media": [
      {
        "source_media_key": "beacon-apartments-1.jpg",
        "media_type": "photo",
        "title": "Beacon Apartments — exterior rendering",
        "url": "/__l5e/assets-v1/ba24b38a-21af-4bec-b7c6-61a373331675/beacon-apartments-1.jpg",
        "display_order": 1,
        "description": "Beacon Apartments — exterior rendering",
        "metadata": {
          "display_order": 1,
          "featured": true
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      },
      {
        "source_media_key": "beacon-apartments-2.jpg",
        "media_type": "photo",
        "title": "Beacon Apartments — estate view",
        "url": "/__l5e/assets-v1/77267137-0c54-4570-a341-9b555c27a41e/beacon-apartments-2.jpg",
        "display_order": 2,
        "description": "Beacon Apartments — estate view",
        "metadata": {
          "display_order": 2,
          "featured": false
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      }
    ]
  },
  {
    "source_key": "zylus-prime-resort",
    "target_slug": "zylus-prime-resort",
    "action": "create_new",
    "estate_data": {
      "name": "Zylus Prime Resort",
      "city": "Lagos",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Eti-Osa",
      "locality": "Sangotedo (Hopeville Estate)",
      "development_corridor": "Off Lekki-Epe Expressway",
      "status": "active",
      "featured": false
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "zylus-prime-resort",
      "slug": "zylus-prime-resort",
      "name": "Zylus Prime Resort",
      "status": "active",
      "currency_code": "NGN",
      "detail_content": {
        "promotion_source_notes": [
          "A promo migration references 7% off and a six-month interest-free promotion; these are not a verified base price or complete payment plan."
        ]
      }
    },
    "options": [],
    "media": []
  },
  {
    "source_key": "capital-gardens-estate",
    "target_slug": "capital-gardens-estate",
    "action": "create_new",
    "estate_data": {
      "name": "Capital Gardens Estate",
      "location": "Along Lekki-Epe Expressway, Eleko, Ibeju-Lekki, Lagos",
      "city": "Ibeju-Lekki",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Ibeju-Lekki",
      "locality": "Eleko",
      "development_corridor": "Along Lekki-Epe Expressway",
      "tagline": "Contemporary living at Eleko, Ibeju-Lekki.",
      "description": "Nestled within Capital Gardens Estate, Capital Terrace is located along the Lekki–Epe Expressway in Eleko, Ibeju-Lekki. It features stylish architecture, thoughtfully designed spaces, and a tranquil environment, combining contemporary living with lasting value.",
      "status": "active",
      "developer": "Imperial Homes Mortgage Bank Limited",
      "featured": false
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "capital-gardens-estate",
      "slug": "capital-gardens-estate",
      "name": "Capital Terrace",
      "category": "housing",
      "description": "Terrace homes within Capital Gardens Estate, along the Lekki-Epe Expressway in Eleko.",
      "status": "active",
      "currency_code": "NGN"
    },
    "options": [
      {
        "source_option_key": "CAPITAL-3BR-TERRACE",
        "label": "3-bedroom terrace",
        "unit_type": "Terrace",
        "bedrooms": 3,
        "has_bq": false,
        "availability_status": "available",
        "price_amount": 95000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "3-bedroom terrace at Capital Gardens Estate."
        }
      }
    ],
    "media": [
      {
        "source_media_key": "capital-terrace-exterior-1.jpg",
        "media_type": "photo",
        "title": "Capital Terrace — exterior view",
        "url": "/__l5e/assets-v1/76856264-9753-4d55-9be4-8ff4b80a7356/capital-terrace-exterior-1.jpg",
        "display_order": 1,
        "description": "Capital Terrace — exterior view",
        "metadata": {
          "display_order": 1,
          "featured": true
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      },
      {
        "source_media_key": "capital-terrace-exterior-2.jpg",
        "media_type": "photo",
        "title": "Capital Terrace — residence",
        "url": "/__l5e/assets-v1/7e736e32-fe85-451b-b996-edd856f30327/capital-terrace-exterior-2.jpg",
        "display_order": 2,
        "description": "Capital Terrace — residence",
        "metadata": {
          "display_order": 2,
          "featured": false
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      }
    ]
  },
  {
    "source_key": "mapple-ville-estate",
    "target_slug": "mapple-ville-estate",
    "action": "create_new",
    "estate_data": {
      "name": "Mapple Ville Estate",
      "location": "By LBS, Lekki-Epe Expressway, Lagos",
      "city": "Lagos",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Eti-Osa",
      "locality": "Ogombo",
      "development_corridor": "By Pan-Atlantic University (LBS), Lekki-Epe Expressway",
      "tagline": "Off-plan homes near LBS.",
      "description": "An off-plan residential development by LBS along the Lekki-Epe Expressway. The brochure describes the homes as an opportunity for homeowners and investors in a growing Lekki neighbourhood.",
      "status": "active",
      "developer": "Imperial Homes Mortgage Bank Limited",
      "featured": false
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "mapple-ville-estate",
      "slug": "mapple-ville-estate",
      "name": "Mapple Ville Estate",
      "category": "housing",
      "description": "Off-plan terraces and apartments by LBS.",
      "status": "active",
      "development_status": "off_plan",
      "currency_code": "NGN"
    },
    "options": [
      {
        "source_option_key": "MAPPLE-3BR-TERRACE",
        "label": "3-bedroom terrace",
        "unit_type": "Terrace",
        "bedrooms": 3,
        "has_bq": false,
        "availability_status": "available",
        "development_status": "off_plan",
        "price_amount": 135000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "Off-plan 3-bedroom terrace."
        }
      },
      {
        "source_option_key": "MAPPLE-3BR-TERRACE-BQ",
        "label": "3-bedroom terrace + BQ",
        "unit_type": "Terrace",
        "bedrooms": 3,
        "has_bq": true,
        "availability_status": "available",
        "development_status": "off_plan",
        "price_amount": 140000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "Off-plan 3-bedroom terrace with boys? quarters."
        }
      },
      {
        "source_option_key": "MAPPLE-2BR-APARTMENT",
        "label": "2-bedroom apartment",
        "unit_type": "Apartment",
        "bedrooms": 2,
        "has_bq": false,
        "availability_status": "available",
        "development_status": "off_plan",
        "price_amount": 105000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "Off-plan 2-bedroom apartment."
        }
      }
    ],
    "media": [
      {
        "source_media_key": "mapple-ville-aerial.jpg",
        "media_type": "photo",
        "title": "Mapple Ville — aerial view",
        "url": "/__l5e/assets-v1/49808b8d-3173-40d1-88d0-cea8321de1d0/mapple-ville-aerial.jpg",
        "display_order": 1,
        "description": "Mapple Ville — aerial view",
        "metadata": {
          "display_order": 1,
          "featured": true
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      },
      {
        "source_media_key": "mapple-ville-terraces.jpg",
        "media_type": "photo",
        "title": "Mapple Ville — terraces",
        "url": "/__l5e/assets-v1/7523785a-9fd3-46f9-8d57-6efd3da943c8/mapple-ville-terraces.jpg",
        "display_order": 2,
        "description": "Mapple Ville — terraces",
        "metadata": {
          "display_order": 2,
          "featured": false
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      }
    ]
  },
  {
    "source_key": "woodsville-estate",
    "target_slug": "woodsville-estate",
    "action": "create_new",
    "estate_data": {
      "name": "Woodsville Estate",
      "location": "Ogombo, by Abraham Adesanya, Lagos",
      "city": "Lagos",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Eti-Osa",
      "locality": "Ogombo",
      "development_corridor": "By Abraham Adesanya roundabout axis",
      "tagline": "Off-plan terrace homes in Ogombo.",
      "description": "An off-plan residential development in Ogombo, by Abraham Adesanya, with two- and three-bedroom terrace homes for homeowners and investors seeking modern living and access to nearby amenities.",
      "status": "active",
      "developer": "Imperial Homes Mortgage Bank Limited",
      "featured": false
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "woodsville-estate",
      "slug": "woodsville-estate",
      "name": "Woodsville Estate",
      "category": "housing",
      "description": "Off-plan terrace homes in Ogombo.",
      "status": "active",
      "development_status": "off_plan",
      "currency_code": "NGN"
    },
    "options": [
      {
        "source_option_key": "WOODSVILLE-3BR-TERRACE-BQ",
        "label": "3-bedroom terrace + BQ",
        "unit_type": "Terrace",
        "bedrooms": 3,
        "has_bq": true,
        "availability_status": "available",
        "development_status": "off_plan",
        "price_amount": 135000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "Off-plan 3-bedroom terrace with boys? quarters."
        }
      },
      {
        "source_option_key": "WOODSVILLE-2BR-TERRACE-BQ",
        "label": "2-bedroom terrace + BQ",
        "unit_type": "Terrace",
        "bedrooms": 2,
        "has_bq": true,
        "availability_status": "available",
        "development_status": "off_plan",
        "price_amount": 130000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "Off-plan 2-bedroom terrace with boys? quarters."
        }
      }
    ],
    "media": [
      {
        "source_media_key": "woodsville-render-1.jpg",
        "media_type": "photo",
        "title": "Woodsville — terrace rendering",
        "url": "/__l5e/assets-v1/b17dce1c-1d0d-44b7-816e-99b9a1f77c73/woodsville-render-1.jpg",
        "display_order": 1,
        "description": "Woodsville — terrace rendering",
        "metadata": {
          "display_order": 1,
          "featured": true
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      },
      {
        "source_media_key": "woodsville-render-2.jpg",
        "media_type": "photo",
        "title": "Woodsville — street rendering",
        "url": "/__l5e/assets-v1/57bad93b-cde6-489d-9e2b-d484533a95cd/woodsville-render-2.jpg",
        "display_order": 2,
        "description": "Woodsville — street rendering",
        "metadata": {
          "display_order": 2,
          "featured": false
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      }
    ]
  },
  {
    "source_key": "the-cove",
    "target_slug": "the-cove",
    "action": "create_new",
    "estate_data": {
      "name": "The Cove",
      "location": "Along Akintunde Close, Yaba, Lagos",
      "city": "Lagos",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Lagos Mainland",
      "locality": "Yaba",
      "development_corridor": "Along Akintunde Close",
      "tagline": "Contemporary living in Yaba.",
      "description": "An exclusive residential development along Akintunde Close, Yaba, with contemporary architecture, refined finishes, and thoughtfully designed spaces.",
      "status": "active",
      "developer": "Imperial Homes Mortgage Bank Limited",
      "featured": false
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "the-cove",
      "slug": "the-cove",
      "name": "The Cove",
      "category": "housing",
      "description": "Maisonette homes along Akintunde Close, Yaba.",
      "status": "active",
      "currency_code": "NGN"
    },
    "options": [
      {
        "source_option_key": "COVE-4BR-MAISONETTE-BQ",
        "label": "4-bedroom maisonette + BQ",
        "unit_type": "Maisonette",
        "bedrooms": 4,
        "has_bq": true,
        "availability_status": "available",
        "price_amount": 250000000,
        "currency_code": "NGN",
        "detail_content": {
          "description": "4-bedroom maisonette with boys? quarters."
        }
      }
    ],
    "media": [
      {
        "source_media_key": "the-cove-interior.jpg",
        "media_type": "photo",
        "title": "The Cove — interior",
        "url": "/__l5e/assets-v1/7272e460-8333-4ac8-b026-99b802b74d20/the-cove-interior.jpg",
        "display_order": 1,
        "description": "The Cove — interior",
        "metadata": {
          "display_order": 1,
          "featured": true
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      },
      {
        "source_media_key": "the-cove-exterior.jpg",
        "media_type": "photo",
        "title": "The Cove — residence",
        "url": "/__l5e/assets-v1/b7c92df9-fafb-44c1-9df2-c3c463f3000c/the-cove-exterior.jpg",
        "display_order": 2,
        "description": "The Cove — residence",
        "metadata": {
          "display_order": 2,
          "featured": false
        },
        "status": "published",
        "source_origin": "wulfri-discover"
      }
    ]
  },
  {
    "source_key": "zylus-imperial-court",
    "target_slug": "zylus-imperial-court",
    "action": "create_new",
    "estate_data": {
      "name": "Zylus Imperial Court",
      "city": "Lagos",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Alimosho",
      "locality": "Akowonjo, Egbeda",
      "development_corridor": "Off Lagos Mainland / Egbeda axis",
      "status": "active",
      "featured": false
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "zylus-imperial-court",
      "slug": "zylus-imperial-court",
      "name": "Zylus Imperial Court",
      "status": "active",
      "currency_code": "NGN",
      "detail_content": {
        "promotion_source_notes": [
          "A promo migration references 7% off and a six-month interest-free promotion; these are not a verified base price or complete payment plan."
        ]
      }
    },
    "options": [],
    "media": []
  },
  {
    "source_key": "rentizy-apartment",
    "target_slug": "rentizy-apartment",
    "action": "create_new",
    "estate_data": {
      "name": "Rentizy Apartment",
      "city": "Lagos",
      "state": "Lagos",
      "country": "Nigeria",
      "country_code": "NG",
      "lga": "Eti-Osa",
      "locality": "Lekki Phase 1",
      "development_corridor": "Marwa Bus Stop corridor",
      "status": "active",
      "featured": false
    },
    "offering_data": {
      "source_system": "wulfri-discover",
      "source_key": "rentizy-apartment",
      "slug": "rentizy-apartment",
      "name": "Rentizy Apartment",
      "status": "active",
      "currency_code": "NGN",
      "detail_content": {
        "promotion_source_notes": [
          "A promo migration references 5% off and a six-month interest-free promotion; these are not a verified base price or complete payment plan."
        ]
      }
    },
    "options": [],
    "media": []
  }
]
$property_catalogue_payload$::JSONB) AS mapped(
  source_key TEXT,
  target_slug TEXT,
  action TEXT,
  estate_data JSONB,
  offering_data JSONB,
  options JSONB,
  media JSONB
);

DO $identity_preflight$
BEGIN
  IF (SELECT COUNT(*) FROM _property_catalogue_import_stage) <> 18
     OR (SELECT COUNT(*) FROM _property_catalogue_import_stage WHERE action = 'match_existing') <> 7
     OR (SELECT COUNT(*) FROM _property_catalogue_import_stage WHERE action = 'create_new') <> 11 THEN
    RAISE EXCEPTION 'Import mapping totals differ from the verified 18/7/11 inventory';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM _property_catalogue_import_stage AS staged
    JOIN public.property_estates AS existing
      ON existing.catalogue_key = staged.target_slug
      OR existing.slug = staged.target_slug
    WHERE existing.catalogue_key IS DISTINCT FROM staged.target_slug
       OR existing.slug IS DISTINCT FROM staged.target_slug
  ) THEN
    RAISE EXCEPTION 'Estate slug/catalogue-key conflict; no rows imported';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM _property_catalogue_import_stage AS staged
    CROSS JOIN LATERAL jsonb_to_record(staged.estate_data) AS expected(name TEXT)
    JOIN public.property_estates AS existing
      ON LOWER(existing.name) = LOWER(expected.name)
    WHERE existing.catalogue_key IS DISTINCT FROM staged.target_slug
       OR existing.slug IS DISTINCT FROM staged.target_slug
  ) THEN
    RAISE EXCEPTION 'Estate name already belongs to a different catalogue identity; no rows imported';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM _property_catalogue_import_stage AS staged
    CROSS JOIN LATERAL jsonb_to_record(staged.estate_data) AS expected(
      name TEXT,
      location TEXT,
      city TEXT,
      state TEXT,
      country TEXT,
      country_code TEXT,
      lga TEXT,
      locality TEXT,
      development_corridor TEXT,
      tagline TEXT,
      description TEXT,
      detail_content JSONB,
      phase TEXT,
      status TEXT,
      title_documentation JSONB,
      developer TEXT,
      featured BOOLEAN,
      map_embed_url TEXT,
      map_url TEXT,
      youtube_video_id TEXT
    )
    JOIN public.property_estates AS existing
      ON existing.catalogue_key = staged.target_slug
     AND existing.slug = staged.target_slug
    WHERE (expected.name IS NOT NULL AND existing.name IS DISTINCT FROM expected.name)
       OR (expected.location IS NOT NULL AND existing.location IS DISTINCT FROM expected.location)
       OR (expected.city IS NOT NULL AND existing.city IS DISTINCT FROM expected.city)
       OR (expected.state IS NOT NULL AND existing.state IS DISTINCT FROM expected.state)
       OR (expected.country IS NOT NULL AND existing.country IS DISTINCT FROM expected.country)
       OR (expected.country_code IS NOT NULL AND existing.country_code IS DISTINCT FROM expected.country_code)
       OR (expected.lga IS NOT NULL AND existing.lga IS DISTINCT FROM expected.lga)
       OR (expected.locality IS NOT NULL AND existing.locality IS DISTINCT FROM expected.locality)
       OR (expected.development_corridor IS NOT NULL AND existing.development_corridor IS DISTINCT FROM expected.development_corridor)
       OR (expected.tagline IS NOT NULL AND existing.tagline IS DISTINCT FROM expected.tagline)
       OR (expected.description IS NOT NULL AND existing.description IS DISTINCT FROM expected.description)
       OR (expected.detail_content IS NOT NULL AND existing.detail_content IS DISTINCT FROM expected.detail_content)
       OR (expected.phase IS NOT NULL AND existing.phase IS DISTINCT FROM expected.phase)
       OR (expected.status IS NOT NULL AND existing.status IS DISTINCT FROM expected.status)
       OR (expected.title_documentation IS NOT NULL AND existing.title_documentation IS DISTINCT FROM expected.title_documentation)
       OR (expected.developer IS NOT NULL AND existing.developer IS DISTINCT FROM expected.developer)
       OR (expected.featured IS NOT NULL AND existing.featured IS DISTINCT FROM expected.featured)
       OR (expected.map_embed_url IS NOT NULL AND existing.map_embed_url IS DISTINCT FROM expected.map_embed_url)
       OR (expected.map_url IS NOT NULL AND existing.map_url IS DISTINCT FROM expected.map_url)
       OR (expected.youtube_video_id IS NOT NULL AND existing.youtube_video_id IS DISTINCT FROM expected.youtube_video_id)
  ) THEN
    RAISE EXCEPTION 'Estate data conflicts with the existing catalogue identity; no rows imported';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM _property_catalogue_import_stage AS staged
    JOIN public.property_offerings AS existing
      ON existing.slug = staged.target_slug
      OR (existing.source_system = staged.offering_data->>'source_system'
          AND existing.source_key = staged.source_key)
    WHERE existing.slug IS DISTINCT FROM staged.target_slug
       OR existing.source_system IS DISTINCT FROM staged.offering_data->>'source_system'
       OR existing.source_key IS DISTINCT FROM staged.source_key
  ) THEN
    RAISE EXCEPTION 'Offering slug/source-identity conflict; no rows imported';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM _property_catalogue_import_stage AS staged
    JOIN public.property_offerings AS existing
      ON existing.source_system = staged.offering_data->>'source_system'
     AND existing.source_key = staged.source_key
    LEFT JOIN public.property_estates AS estate ON estate.id = existing.estate_id
    WHERE estate.id IS NULL
       OR estate.catalogue_key IS DISTINCT FROM staged.target_slug
       OR estate.slug IS DISTINCT FROM staged.target_slug
  ) THEN
    RAISE EXCEPTION 'Offering is associated with a different estate identity; no rows imported';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM _property_catalogue_import_stage AS staged
    CROSS JOIN LATERAL jsonb_to_record(staged.offering_data) AS expected(name TEXT)
    JOIN public.property_estates AS estate
      ON estate.catalogue_key = staged.target_slug
     AND estate.slug = staged.target_slug
    JOIN public.property_offerings AS existing
      ON existing.estate_id = estate.id
     AND LOWER(existing.name) = LOWER(expected.name)
    WHERE existing.slug IS DISTINCT FROM staged.target_slug
  ) THEN
    RAISE EXCEPTION 'Offering name already belongs to a different slug; no rows imported';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM _property_catalogue_import_stage AS staged
    CROSS JOIN LATERAL jsonb_to_record(staged.offering_data) AS expected(
      source_system TEXT,
      source_key TEXT,
      slug TEXT,
      name TEXT,
      category TEXT,
      subcategory TEXT,
      description TEXT,
      status TEXT,
      availability_status TEXT,
      development_status TEXT,
      features TEXT[],
      price_from_display TEXT,
      price_from_amount NUMERIC,
      currency_code TEXT,
      detail_content JSONB
    )
    JOIN public.property_estates AS estate
      ON estate.catalogue_key = staged.target_slug
     AND estate.slug = staged.target_slug
    JOIN public.property_offerings AS existing
      ON existing.slug = staged.target_slug
      OR (existing.source_system = expected.source_system
          AND existing.source_key = expected.source_key)
    WHERE existing.estate_id IS DISTINCT FROM estate.id
       OR (expected.source_system IS NOT NULL AND existing.source_system IS DISTINCT FROM expected.source_system)
       OR (expected.source_key IS NOT NULL AND existing.source_key IS DISTINCT FROM expected.source_key)
       OR (expected.slug IS NOT NULL AND existing.slug IS DISTINCT FROM expected.slug)
       OR (expected.name IS NOT NULL AND existing.name IS DISTINCT FROM expected.name)
       OR (expected.category IS NOT NULL AND existing.category IS DISTINCT FROM expected.category)
       OR (expected.subcategory IS NOT NULL AND existing.subcategory IS DISTINCT FROM expected.subcategory)
       OR (expected.description IS NOT NULL AND existing.description IS DISTINCT FROM expected.description)
       OR (expected.status IS NOT NULL AND existing.status IS DISTINCT FROM expected.status)
       OR (expected.availability_status IS NOT NULL AND existing.availability_status IS DISTINCT FROM expected.availability_status)
       OR (expected.development_status IS NOT NULL AND existing.development_status IS DISTINCT FROM expected.development_status)
       OR (expected.features IS NOT NULL AND existing.features IS DISTINCT FROM expected.features)
       OR (expected.price_from_display IS NOT NULL AND existing.price_from_display IS DISTINCT FROM expected.price_from_display)
       OR (expected.price_from_amount IS NOT NULL AND existing.price_from_amount IS DISTINCT FROM expected.price_from_amount)
       OR (expected.currency_code IS NOT NULL AND existing.currency_code IS DISTINCT FROM expected.currency_code)
       OR (expected.detail_content IS NOT NULL AND existing.detail_content IS DISTINCT FROM expected.detail_content)
  ) THEN
    RAISE EXCEPTION 'Offering data conflicts with the existing catalogue identity; no rows imported';
  END IF;
END;
$identity_preflight$;

INSERT INTO public.property_estates (
  catalogue_key, slug, name, location, city, state, country, country_code,
  lga, locality, development_corridor, tagline, description, detail_content,
  phase, status, title_documentation, developer, featured,
  map_embed_url, map_url, youtube_video_id
)
SELECT
  staged.target_slug,
  staged.target_slug,
  expected.name,
  expected.location,
  expected.city,
  expected.state,
  expected.country,
  expected.country_code,
  expected.lga,
  expected.locality,
  expected.development_corridor,
  expected.tagline,
  expected.description,
  expected.detail_content,
  expected.phase,
  COALESCE(expected.status, 'active'),
  expected.title_documentation,
  expected.developer,
  COALESCE(expected.featured, FALSE),
  expected.map_embed_url,
  expected.map_url,
  expected.youtube_video_id
FROM _property_catalogue_import_stage AS staged
CROSS JOIN LATERAL jsonb_to_record(staged.estate_data) AS expected(
  name TEXT,
  location TEXT,
  city TEXT,
  state TEXT,
  country TEXT,
  country_code TEXT,
  lga TEXT,
  locality TEXT,
  development_corridor TEXT,
  tagline TEXT,
  description TEXT,
  detail_content JSONB,
  phase TEXT,
  status TEXT,
  title_documentation JSONB,
  developer TEXT,
  featured BOOLEAN,
  map_embed_url TEXT,
  map_url TEXT,
  youtube_video_id TEXT
)
ON CONFLICT DO NOTHING;

INSERT INTO public.property_offerings (
  estate_id, source_system, source_key, slug, name, category, subcategory,
  description, status, availability_status, development_status, features,
  price_from_display, price_from_amount, currency_code, detail_content
)
SELECT
  estate.id,
  expected.source_system,
  expected.source_key,
  expected.slug,
  expected.name,
  expected.category,
  expected.subcategory,
  expected.description,
  COALESCE(expected.status, 'active'),
  expected.availability_status,
  expected.development_status,
  expected.features,
  expected.price_from_display,
  expected.price_from_amount,
  COALESCE(expected.currency_code, 'NGN'),
  expected.detail_content
FROM _property_catalogue_import_stage AS staged
JOIN public.property_estates AS estate
  ON estate.catalogue_key = staged.target_slug
 AND estate.slug = staged.target_slug
CROSS JOIN LATERAL jsonb_to_record(staged.offering_data) AS expected(
  source_system TEXT,
  source_key TEXT,
  slug TEXT,
  name TEXT,
  category TEXT,
  subcategory TEXT,
  description TEXT,
  status TEXT,
  availability_status TEXT,
  development_status TEXT,
  features TEXT[],
  price_from_display TEXT,
  price_from_amount NUMERIC,
  currency_code TEXT,
  detail_content JSONB
)
ON CONFLICT DO NOTHING;

DO $parent_verification$
BEGIN
  IF (
    SELECT COUNT(*)
    FROM _property_catalogue_import_stage AS staged
    JOIN public.property_estates AS estate
      ON estate.catalogue_key = staged.target_slug
     AND estate.slug = staged.target_slug
  ) <> 18 THEN
    RAISE EXCEPTION 'Estate association verification failed; transaction will roll back';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM _property_catalogue_import_stage AS staged
    CROSS JOIN LATERAL jsonb_to_record(staged.estate_data) AS expected(
      name TEXT,
      location TEXT,
      city TEXT,
      state TEXT,
      country TEXT,
      country_code TEXT,
      lga TEXT,
      locality TEXT,
      development_corridor TEXT,
      tagline TEXT,
      description TEXT,
      detail_content JSONB,
      phase TEXT,
      status TEXT,
      title_documentation JSONB,
      developer TEXT,
      featured BOOLEAN,
      map_embed_url TEXT,
      map_url TEXT,
      youtube_video_id TEXT
    )
    JOIN public.property_estates AS estate
      ON estate.catalogue_key = staged.target_slug
     AND estate.slug = staged.target_slug
    WHERE (expected.name IS NOT NULL AND estate.name IS DISTINCT FROM expected.name)
       OR (expected.location IS NOT NULL AND estate.location IS DISTINCT FROM expected.location)
       OR (expected.city IS NOT NULL AND estate.city IS DISTINCT FROM expected.city)
       OR (expected.state IS NOT NULL AND estate.state IS DISTINCT FROM expected.state)
       OR (expected.country IS NOT NULL AND estate.country IS DISTINCT FROM expected.country)
       OR (expected.country_code IS NOT NULL AND estate.country_code IS DISTINCT FROM expected.country_code)
       OR (expected.lga IS NOT NULL AND estate.lga IS DISTINCT FROM expected.lga)
       OR (expected.locality IS NOT NULL AND estate.locality IS DISTINCT FROM expected.locality)
       OR (expected.development_corridor IS NOT NULL AND estate.development_corridor IS DISTINCT FROM expected.development_corridor)
       OR (expected.tagline IS NOT NULL AND estate.tagline IS DISTINCT FROM expected.tagline)
       OR (expected.description IS NOT NULL AND estate.description IS DISTINCT FROM expected.description)
       OR (expected.detail_content IS NOT NULL AND estate.detail_content IS DISTINCT FROM expected.detail_content)
       OR (expected.phase IS NOT NULL AND estate.phase IS DISTINCT FROM expected.phase)
       OR (expected.status IS NOT NULL AND estate.status IS DISTINCT FROM expected.status)
       OR (expected.title_documentation IS NOT NULL AND estate.title_documentation IS DISTINCT FROM expected.title_documentation)
       OR (expected.developer IS NOT NULL AND estate.developer IS DISTINCT FROM expected.developer)
       OR (expected.featured IS NOT NULL AND estate.featured IS DISTINCT FROM expected.featured)
       OR (expected.map_embed_url IS NOT NULL AND estate.map_embed_url IS DISTINCT FROM expected.map_embed_url)
       OR (expected.map_url IS NOT NULL AND estate.map_url IS DISTINCT FROM expected.map_url)
       OR (expected.youtube_video_id IS NOT NULL AND estate.youtube_video_id IS DISTINCT FROM expected.youtube_video_id)
  ) THEN
    RAISE EXCEPTION 'Estate data verification failed; transaction will roll back';
  END IF;

  IF (
    SELECT COUNT(*)
    FROM _property_catalogue_import_stage AS staged
    JOIN public.property_estates AS estate
      ON estate.catalogue_key = staged.target_slug
     AND estate.slug = staged.target_slug
    JOIN public.property_offerings AS offering
      ON offering.estate_id = estate.id
     AND offering.slug = staged.target_slug
     AND offering.source_system = staged.offering_data->>'source_system'
     AND offering.source_key = staged.source_key
  ) <> 18 THEN
    RAISE EXCEPTION 'Offering association verification failed; transaction will roll back';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM _property_catalogue_import_stage AS staged
    CROSS JOIN LATERAL jsonb_to_record(staged.offering_data) AS expected(
      source_system TEXT,
      source_key TEXT,
      slug TEXT,
      name TEXT,
      category TEXT,
      subcategory TEXT,
      description TEXT,
      status TEXT,
      availability_status TEXT,
      development_status TEXT,
      features TEXT[],
      price_from_display TEXT,
      price_from_amount NUMERIC,
      currency_code TEXT,
      detail_content JSONB
    )
    JOIN public.property_estates AS estate
      ON estate.catalogue_key = staged.target_slug
     AND estate.slug = staged.target_slug
    JOIN public.property_offerings AS offering
      ON offering.estate_id = estate.id
     AND offering.slug = staged.target_slug
     AND offering.source_system = expected.source_system
     AND offering.source_key = expected.source_key
    WHERE offering.estate_id IS DISTINCT FROM estate.id
       OR (expected.source_system IS NOT NULL AND offering.source_system IS DISTINCT FROM expected.source_system)
       OR (expected.source_key IS NOT NULL AND offering.source_key IS DISTINCT FROM expected.source_key)
       OR (expected.slug IS NOT NULL AND offering.slug IS DISTINCT FROM expected.slug)
       OR (expected.name IS NOT NULL AND offering.name IS DISTINCT FROM expected.name)
       OR (expected.category IS NOT NULL AND offering.category IS DISTINCT FROM expected.category)
       OR (expected.subcategory IS NOT NULL AND offering.subcategory IS DISTINCT FROM expected.subcategory)
       OR (expected.description IS NOT NULL AND offering.description IS DISTINCT FROM expected.description)
       OR (expected.status IS NOT NULL AND offering.status IS DISTINCT FROM expected.status)
       OR (expected.availability_status IS NOT NULL AND offering.availability_status IS DISTINCT FROM expected.availability_status)
       OR (expected.development_status IS NOT NULL AND offering.development_status IS DISTINCT FROM expected.development_status)
       OR (expected.features IS NOT NULL AND offering.features IS DISTINCT FROM expected.features)
       OR (expected.price_from_display IS NOT NULL AND offering.price_from_display IS DISTINCT FROM expected.price_from_display)
       OR (expected.price_from_amount IS NOT NULL AND offering.price_from_amount IS DISTINCT FROM expected.price_from_amount)
       OR (expected.currency_code IS NOT NULL AND offering.currency_code IS DISTINCT FROM expected.currency_code)
       OR (expected.detail_content IS NOT NULL AND offering.detail_content IS DISTINCT FROM expected.detail_content)
  ) THEN
    RAISE EXCEPTION 'Offering data verification failed; transaction will roll back';
  END IF;
END;
$parent_verification$;

DO $child_preflight$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM _property_catalogue_import_stage AS staged
    JOIN public.property_offerings AS offering
      ON offering.slug = staged.target_slug
     AND offering.source_system = staged.offering_data->>'source_system'
     AND offering.source_key = staged.source_key
    CROSS JOIN LATERAL jsonb_array_elements(staged.options) AS item(value)
    CROSS JOIN LATERAL jsonb_to_record(item.value) AS expected(
      source_option_key TEXT,
      label TEXT,
      unit_type TEXT,
      size_value NUMERIC,
      size_unit TEXT,
      size_display TEXT,
      bedrooms INTEGER,
      has_bq BOOLEAN,
      availability_status TEXT,
      development_status TEXT,
      price_display TEXT,
      price_amount NUMERIC,
      currency_code TEXT,
      payment_plans JSONB,
      features TEXT[],
      detail_content JSONB
    )
    JOIN public.property_offering_options AS existing
      ON existing.offering_id = offering.id
     AND existing.source_option_key = expected.source_option_key
    WHERE (expected.label IS NOT NULL AND existing.label IS DISTINCT FROM expected.label)
       OR (expected.unit_type IS NOT NULL AND existing.unit_type IS DISTINCT FROM expected.unit_type)
       OR (expected.size_value IS NOT NULL AND existing.size_value IS DISTINCT FROM expected.size_value)
       OR (expected.size_unit IS NOT NULL AND existing.size_unit IS DISTINCT FROM expected.size_unit)
       OR (expected.size_display IS NOT NULL AND existing.size_display IS DISTINCT FROM expected.size_display)
       OR (expected.bedrooms IS NOT NULL AND existing.bedrooms IS DISTINCT FROM expected.bedrooms)
       OR (expected.has_bq IS NOT NULL AND existing.has_bq IS DISTINCT FROM expected.has_bq)
       OR (expected.availability_status IS NOT NULL AND existing.availability_status IS DISTINCT FROM expected.availability_status)
       OR (expected.development_status IS NOT NULL AND existing.development_status IS DISTINCT FROM expected.development_status)
       OR (expected.price_display IS NOT NULL AND existing.price_display IS DISTINCT FROM expected.price_display)
       OR (expected.price_amount IS NOT NULL AND existing.price_amount IS DISTINCT FROM expected.price_amount)
       OR (expected.currency_code IS NOT NULL AND existing.currency_code IS DISTINCT FROM expected.currency_code)
       OR (expected.payment_plans IS NOT NULL AND existing.payment_plans IS DISTINCT FROM expected.payment_plans)
       OR (expected.features IS NOT NULL AND existing.features IS DISTINCT FROM expected.features)
       OR (expected.detail_content IS NOT NULL AND existing.detail_content IS DISTINCT FROM expected.detail_content)
  ) THEN
    RAISE EXCEPTION 'Option source identity conflicts with different option data; no rows imported';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM _property_catalogue_import_stage AS staged
    JOIN public.property_estates AS estate
      ON estate.catalogue_key = staged.target_slug
     AND estate.slug = staged.target_slug
    CROSS JOIN LATERAL jsonb_array_elements(staged.media) AS item(value)
    CROSS JOIN LATERAL jsonb_to_record(item.value) AS expected(
      source_media_key TEXT,
      media_type TEXT,
      title TEXT,
      description TEXT,
      url TEXT,
      metadata JSONB,
      display_order INTEGER,
      status TEXT,
      source_origin TEXT
    )
    JOIN public.property_estate_media AS existing
      ON existing.estate_id = estate.id
     AND existing.source_media_key = expected.source_media_key
    WHERE (expected.media_type IS NOT NULL AND existing.media_type IS DISTINCT FROM expected.media_type)
       OR (expected.title IS NOT NULL AND existing.title IS DISTINCT FROM expected.title)
       OR (expected.description IS NOT NULL AND existing.description IS DISTINCT FROM expected.description)
       OR existing.url IS DISTINCT FROM expected.url
       OR existing.metadata IS DISTINCT FROM CASE
         WHEN expected.metadata IS NULL THEN jsonb_build_object('source_origin', expected.source_origin)
         ELSE expected.metadata || jsonb_build_object('source_origin', expected.source_origin)
       END
       OR (expected.display_order IS NOT NULL AND existing.display_order IS DISTINCT FROM expected.display_order)
       OR (expected.status IS NOT NULL AND existing.status IS DISTINCT FROM expected.status)
  ) THEN
    RAISE EXCEPTION 'Media source identity conflicts with a different asset; no rows imported';
  END IF;
END;
$child_preflight$;

INSERT INTO public.property_offering_options (
  offering_id, source_option_key, label, unit_type, size_value, size_unit,
  size_display, bedrooms, has_bq, availability_status, development_status,
  price_display, price_amount, currency_code, payment_plans, features, detail_content
)
SELECT
  offering.id,
  expected.source_option_key,
  expected.label,
  expected.unit_type,
  expected.size_value,
  expected.size_unit,
  expected.size_display,
  expected.bedrooms,
  expected.has_bq,
  expected.availability_status,
  expected.development_status,
  expected.price_display,
  expected.price_amount,
  expected.currency_code,
  expected.payment_plans,
  expected.features,
  expected.detail_content
FROM _property_catalogue_import_stage AS staged
JOIN public.property_offerings AS offering
  ON offering.slug = staged.target_slug
 AND offering.source_system = staged.offering_data->>'source_system'
 AND offering.source_key = staged.source_key
CROSS JOIN LATERAL jsonb_array_elements(staged.options) AS item(value)
CROSS JOIN LATERAL jsonb_to_record(item.value) AS expected(
  source_option_key TEXT,
  label TEXT,
  unit_type TEXT,
  size_value NUMERIC,
  size_unit TEXT,
  size_display TEXT,
  bedrooms INTEGER,
  has_bq BOOLEAN,
  availability_status TEXT,
  development_status TEXT,
  price_display TEXT,
  price_amount NUMERIC,
  currency_code TEXT,
  payment_plans JSONB,
  features TEXT[],
  detail_content JSONB
)
ON CONFLICT (offering_id, source_option_key) DO NOTHING;

INSERT INTO public.property_estate_media (
  estate_id, source_media_key, media_type, title, description, url,
  metadata, display_order, status
)
SELECT
  estate.id,
  expected.source_media_key,
  expected.media_type,
  expected.title,
  expected.description,
  expected.url,
  CASE
    WHEN expected.metadata IS NULL THEN jsonb_build_object('source_origin', expected.source_origin)
    ELSE expected.metadata || jsonb_build_object('source_origin', expected.source_origin)
  END,
  expected.display_order,
  COALESCE(expected.status, 'published')
FROM _property_catalogue_import_stage AS staged
JOIN public.property_estates AS estate
  ON estate.catalogue_key = staged.target_slug
 AND estate.slug = staged.target_slug
CROSS JOIN LATERAL jsonb_array_elements(staged.media) AS item(value)
CROSS JOIN LATERAL jsonb_to_record(item.value) AS expected(
  source_media_key TEXT,
  media_type TEXT,
  title TEXT,
  description TEXT,
  url TEXT,
  metadata JSONB,
  display_order INTEGER,
  status TEXT,
  source_origin TEXT
)
ON CONFLICT (estate_id, source_media_key) DO NOTHING;

DO $final_verification$
DECLARE
  expected_media BIGINT;
  actual_media BIGINT;
  expected_discover_media BIGINT;
  actual_discover_media BIGINT;
  expected_static_media BIGINT;
  actual_static_media BIGINT;
  actual_options BIGINT;
BEGIN
  SELECT COUNT(*) INTO actual_options
  FROM _property_catalogue_import_stage AS staged
  JOIN public.property_offerings AS offering
    ON offering.slug = staged.target_slug
   AND offering.source_system = staged.offering_data->>'source_system'
   AND offering.source_key = staged.source_key
  CROSS JOIN LATERAL jsonb_array_elements(staged.options) AS item(value)
  CROSS JOIN LATERAL jsonb_to_record(item.value) AS expected(
    source_option_key TEXT,
    label TEXT,
    unit_type TEXT,
    size_value NUMERIC,
    size_unit TEXT,
    size_display TEXT,
    bedrooms INTEGER,
    has_bq BOOLEAN,
    availability_status TEXT,
    development_status TEXT,
    price_display TEXT,
    price_amount NUMERIC,
    currency_code TEXT,
    payment_plans JSONB,
    features TEXT[],
    detail_content JSONB
  )
  JOIN public.property_offering_options AS offering_option
    ON offering_option.offering_id = offering.id
   AND offering_option.source_option_key = expected.source_option_key
  WHERE (expected.label IS NULL OR offering_option.label IS NOT DISTINCT FROM expected.label)
    AND (expected.unit_type IS NULL OR offering_option.unit_type IS NOT DISTINCT FROM expected.unit_type)
    AND (expected.size_value IS NULL OR offering_option.size_value IS NOT DISTINCT FROM expected.size_value)
    AND (expected.size_unit IS NULL OR offering_option.size_unit IS NOT DISTINCT FROM expected.size_unit)
    AND (expected.size_display IS NULL OR offering_option.size_display IS NOT DISTINCT FROM expected.size_display)
    AND (expected.bedrooms IS NULL OR offering_option.bedrooms IS NOT DISTINCT FROM expected.bedrooms)
    AND (expected.has_bq IS NULL OR offering_option.has_bq IS NOT DISTINCT FROM expected.has_bq)
    AND (expected.availability_status IS NULL OR offering_option.availability_status IS NOT DISTINCT FROM expected.availability_status)
    AND (expected.development_status IS NULL OR offering_option.development_status IS NOT DISTINCT FROM expected.development_status)
    AND (expected.price_display IS NULL OR offering_option.price_display IS NOT DISTINCT FROM expected.price_display)
    AND (expected.price_amount IS NULL OR offering_option.price_amount IS NOT DISTINCT FROM expected.price_amount)
    AND (expected.currency_code IS NULL OR offering_option.currency_code IS NOT DISTINCT FROM expected.currency_code)
    AND (expected.payment_plans IS NULL OR offering_option.payment_plans IS NOT DISTINCT FROM expected.payment_plans)
    AND (expected.features IS NULL OR offering_option.features IS NOT DISTINCT FROM expected.features)
    AND (expected.detail_content IS NULL OR offering_option.detail_content IS NOT DISTINCT FROM expected.detail_content);

  IF actual_options <> 14 THEN
    RAISE EXCEPTION 'Expected 14 mapped options, found %; transaction will roll back', actual_options;
  END IF;

  SELECT
    COUNT(*),
    COUNT(*) FILTER (WHERE item.value->>'source_origin' = 'wulfri-discover'),
    COUNT(*) FILTER (WHERE item.value->>'source_origin' = 'wulfri-homes')
  INTO expected_media, expected_discover_media, expected_static_media
  FROM _property_catalogue_import_stage AS staged
  CROSS JOIN LATERAL jsonb_array_elements(staged.media) AS item(value);

  IF expected_media <> 41
   OR expected_discover_media <> 16
   OR expected_static_media <> 25 THEN
    RAISE EXCEPTION 'Expected 41 media records (16 Discover, 25 Wulfri Homes); staged %, %, %; transaction will roll back',
    expected_media, expected_discover_media, expected_static_media;
  END IF;

  SELECT
    COUNT(*),
    COUNT(*) FILTER (WHERE item.value->>'source_origin' = 'wulfri-discover'),
    COUNT(*) FILTER (WHERE item.value->>'source_origin' = 'wulfri-homes')
  INTO actual_media, actual_discover_media, actual_static_media
  FROM _property_catalogue_import_stage AS staged
  JOIN public.property_estates AS estate
    ON estate.catalogue_key = staged.target_slug
   AND estate.slug = staged.target_slug
  CROSS JOIN LATERAL jsonb_array_elements(staged.media) AS item(value)
  JOIN public.property_estate_media AS media
    ON media.estate_id = estate.id
   AND media.source_media_key = item.value->>'source_media_key'
  WHERE media.media_type IS NOT DISTINCT FROM item.value->>'media_type'
    AND media.title IS NOT DISTINCT FROM item.value->>'title'
    AND (item.value->>'description' IS NULL OR media.description IS NOT DISTINCT FROM item.value->>'description')
    AND media.url IS NOT DISTINCT FROM item.value->>'url'
    AND media.metadata IS NOT DISTINCT FROM CASE
      WHEN item.value->'metadata' IS NULL THEN jsonb_build_object('source_origin', item.value->>'source_origin')
      ELSE item.value->'metadata' || jsonb_build_object('source_origin', item.value->>'source_origin')
    END
    AND (item.value->>'display_order' IS NULL OR media.display_order IS NOT DISTINCT FROM (item.value->>'display_order')::INTEGER)
    AND (item.value->>'status' IS NULL OR media.status IS NOT DISTINCT FROM item.value->>'status');

  IF actual_media <> 41
   OR actual_media <> expected_media
   OR actual_discover_media <> 16
   OR actual_discover_media <> expected_discover_media
   OR actual_static_media <> 25
   OR actual_static_media <> expected_static_media THEN
    RAISE EXCEPTION 'Media verification failed: expected 41 records (16 Discover, 25 Wulfri Homes); verified %, %, %; transaction will roll back',
    actual_media, actual_discover_media, actual_static_media;
  END IF;
END;
$final_verification$;

COMMIT;
