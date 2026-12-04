export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  // Allows to automatically instantiate createClient with right options
  // instead of createClient<Database, { PostgrestVersion: 'XX' }>(URL, KEY)
  __InternalSupabase: {
    PostgrestVersion: "17.1"
  }
  public: {
    Tables: {
      leads: {
        Row: {
          admin_notes: string | null
          assigned_to: string | null
          budget: string | null
          buyer_type: string | null
          country: string | null
          created_at: string
          email: string
          full_name: string
          id: string
          message: string | null
          payment_plan: string | null
          phone: string
          plot_size: string | null
          priority: string
          project_interest: string
          score: number
          source: string | null
          status: string
          timeline: string | null
          updated_at: string
          utm_campaign: string | null
          utm_medium: string | null
          utm_source: string | null
        }
        ComputedFields: never
        Insert: {
          admin_notes?: string | null
          assigned_to?: string | null
          budget?: string | null
          buyer_type?: string | null
          country?: string | null
          created_at?: string
          email: string
          full_name: string
          id?: string
          message?: string | null
          payment_plan?: string | null
          phone: string
          plot_size?: string | null
          priority?: string
          project_interest?: string
          score?: number
          source?: string | null
          status?: string
          timeline?: string | null
          updated_at?: string
          utm_campaign?: string | null
          utm_medium?: string | null
          utm_source?: string | null
        }
        Update: {
          admin_notes?: string | null
          assigned_to?: string | null
          budget?: string | null
          buyer_type?: string | null
          country?: string | null
          created_at?: string
          email?: string
          full_name?: string
          id?: string
          message?: string | null
          payment_plan?: string | null
          phone?: string
          plot_size?: string | null
          priority?: string
          project_interest?: string
          score?: number
          source?: string | null
          status?: string
          timeline?: string | null
          updated_at?: string
          utm_campaign?: string | null
          utm_medium?: string | null
          utm_source?: string | null
        }
        Relationships: []
      }
      profiles: {
        Row: {
          avatar_url: string | null
          created_at: string
          display_name: string
          id: string
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          avatar_url?: string | null
          created_at?: string
          display_name: string
          id: string
          updated_at?: string
        }
        Update: {
          avatar_url?: string | null
          created_at?: string
          display_name?: string
          id?: string
          updated_at?: string
        }
        Relationships: []
      }
      property_estate_media: {
        Row: {
          created_at: string
          description: string | null
          display_order: number | null
          estate_id: string
          id: string
          media_type: string
          metadata: Json | null
          source_media_key: string
          status: string
          title: string
          updated_at: string
          url: string
        }
        ComputedFields: never
        Insert: {
          created_at?: string
          description?: string | null
          display_order?: number | null
          estate_id: string
          id?: string
          media_type: string
          metadata?: Json | null
          source_media_key: string
          status?: string
          title: string
          updated_at?: string
          url: string
        }
        Update: {
          created_at?: string
          description?: string | null
          display_order?: number | null
          estate_id?: string
          id?: string
          media_type?: string
          metadata?: Json | null
          source_media_key?: string
          status?: string
          title?: string
          updated_at?: string
          url?: string
        }
        Relationships: [
          {
            foreignKeyName: "property_estate_media_estate_id_fkey"
            columns: ["estate_id"]
            isOneToOne: false
            referencedRelation: "property_estates"
            referencedColumns: ["id"]
          },
        ]
      }
      property_estates: {
        Row: {
          catalogue_key: string
          city: string | null
          country: string | null
          country_code: string | null
          created_at: string
          description: string | null
          detail_content: Json | null
          developer: string | null
          development_corridor: string | null
          featured: boolean
          id: string
          lga: string | null
          locality: string | null
          location: string | null
          map_embed_url: string | null
          map_url: string | null
          name: string
          phase: string | null
          slug: string
          state: string | null
          status: string
          tagline: string | null
          title_documentation: Json | null
          updated_at: string
          youtube_video_id: string | null
        }
        ComputedFields: never
        Insert: {
          catalogue_key: string
          city?: string | null
          country?: string | null
          country_code?: string | null
          created_at?: string
          description?: string | null
          detail_content?: Json | null
          developer?: string | null
          development_corridor?: string | null
          featured?: boolean
          id?: string
          lga?: string | null
          locality?: string | null
          location?: string | null
          map_embed_url?: string | null
          map_url?: string | null
          name: string
          phase?: string | null
          slug: string
          state?: string | null
          status?: string
          tagline?: string | null
          title_documentation?: Json | null
          updated_at?: string
          youtube_video_id?: string | null
        }
        Update: {
          catalogue_key?: string
          city?: string | null
          country?: string | null
          country_code?: string | null
          created_at?: string
          description?: string | null
          detail_content?: Json | null
          developer?: string | null
          development_corridor?: string | null
          featured?: boolean
          id?: string
          lga?: string | null
          locality?: string | null
          location?: string | null
          map_embed_url?: string | null
          map_url?: string | null
          name?: string
          phase?: string | null
          slug?: string
          state?: string | null
          status?: string
          tagline?: string | null
          title_documentation?: Json | null
          updated_at?: string
          youtube_video_id?: string | null
        }
        Relationships: []
      }
      property_offering_options: {
        Row: {
          availability_status: string | null
          bedrooms: number | null
          created_at: string
          currency_code: string | null
          detail_content: Json | null
          development_status: string | null
          features: string[] | null
          has_bq: boolean | null
          id: string
          label: string
          offering_id: string
          payment_plans: Json | null
          price_amount: number | null
          price_display: string | null
          size_display: string | null
          size_unit: string | null
          size_value: number | null
          source_option_key: string
          unit_type: string | null
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          availability_status?: string | null
          bedrooms?: number | null
          created_at?: string
          currency_code?: string | null
          detail_content?: Json | null
          development_status?: string | null
          features?: string[] | null
          has_bq?: boolean | null
          id?: string
          label: string
          offering_id: string
          payment_plans?: Json | null
          price_amount?: number | null
          price_display?: string | null
          size_display?: string | null
          size_unit?: string | null
          size_value?: number | null
          source_option_key: string
          unit_type?: string | null
          updated_at?: string
        }
        Update: {
          availability_status?: string | null
          bedrooms?: number | null
          created_at?: string
          currency_code?: string | null
          detail_content?: Json | null
          development_status?: string | null
          features?: string[] | null
          has_bq?: boolean | null
          id?: string
          label?: string
          offering_id?: string
          payment_plans?: Json | null
          price_amount?: number | null
          price_display?: string | null
          size_display?: string | null
          size_unit?: string | null
          size_value?: number | null
          source_option_key?: string
          unit_type?: string | null
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "property_offering_options_offering_id_fkey"
            columns: ["offering_id"]
            isOneToOne: false
            referencedRelation: "property_offerings"
            referencedColumns: ["id"]
          },
        ]
      }
      property_offerings: {
        Row: {
          availability_status: string | null
          category: string | null
          created_at: string
          currency_code: string
          description: string | null
          detail_content: Json | null
          development_status: string | null
          estate_id: string
          features: string[] | null
          id: string
          name: string
          price_from_amount: number | null
          price_from_display: string | null
          slug: string
          source_key: string
          source_system: string
          status: string
          subcategory: string | null
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          availability_status?: string | null
          category?: string | null
          created_at?: string
          currency_code?: string
          description?: string | null
          detail_content?: Json | null
          development_status?: string | null
          estate_id: string
          features?: string[] | null
          id?: string
          name: string
          price_from_amount?: number | null
          price_from_display?: string | null
          slug: string
          source_key: string
          source_system?: string
          status?: string
          subcategory?: string | null
          updated_at?: string
        }
        Update: {
          availability_status?: string | null
          category?: string | null
          created_at?: string
          currency_code?: string
          description?: string | null
          detail_content?: Json | null
          development_status?: string | null
          estate_id?: string
          features?: string[] | null
          id?: string
          name?: string
          price_from_amount?: number | null
          price_from_display?: string | null
          slug?: string
          source_key?: string
          source_system?: string
          status?: string
          subcategory?: string | null
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "property_offerings_estate_id_fkey"
            columns: ["estate_id"]
            isOneToOne: false
            referencedRelation: "property_estates"
            referencedColumns: ["id"]
          },
        ]
      }
      user_roles: {
        Row: {
          created_at: string
          id: string
          role: Database["public"]["Enums"]["app_role"]
          user_id: string
        }
        ComputedFields: never
        Insert: {
          created_at?: string
          id?: string
          role: Database["public"]["Enums"]["app_role"]
          user_id: string
        }
        Update: {
          created_at?: string
          id?: string
          role?: Database["public"]["Enums"]["app_role"]
          user_id?: string
        }
        Relationships: []
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      has_role: {
        Args: {
          _role: Database["public"]["Enums"]["app_role"]
          _user_id: string
        }
        Returns: boolean
      }
    }
    Enums: {
      app_role: "admin" | "moderator" | "user"
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">]

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] &
        DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] &
        DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R
      }
      ? R
      : never
    : never

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I
      }
      ? I
      : never
    : never

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U
      }
      ? U
      : never
    : never

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends (DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never) = never,
> = DefaultSchemaEnumNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends (PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never) = never,
> = PublicCompositeTypeNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never

export const Constants = {
  public: {
    Enums: {
      app_role: ["admin", "moderator", "user"],
    },
  },
} as const
